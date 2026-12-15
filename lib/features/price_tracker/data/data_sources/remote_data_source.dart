import 'dart:convert';
import 'dart:developer';

import 'package:hypurr/core/websocket.dart';
import 'package:hypurr/features/price_tracker/data/models/price_model.dart';
import 'package:hypurr/features/price_tracker/domain/entities/prices.dart';
import 'package:rxdart/rxdart.dart';

class RemoteDataSource {
  final WebsocketService _websocketService;

  RemoteDataSource(this._websocketService);

  Stream<PriceFeedEvent> connectToStream() {
    return Stream.multi((controller) {
      var attempt = 0;
      final subscription =
          RetryWhenStream<PriceFeedEvent>(
            () async* {
              final channel = _websocketService.connect();
              try {
                await channel.ready;
                channel.sink.add(
                  '{"method": "subscribe", "subscription": {"type": "allMids"}}',
                );

                yield* channel.stream
                    .map((event) {
                      final message =
                          jsonDecode(event as String) as Map<String, dynamic>;
                      if (message['channel'] == 'allMids') {
                        return AllMidsModel.fromJson(message['data']);
                      }
                      return null;
                    })
                    .whereType<AllMidsModel>()
                    .timeout(const Duration(seconds: 5))
                    .sampleTime(const Duration(seconds: 1))
                    .doOnData((_) => attempt = 0)
                    .map<PriceFeedEvent>(PriceFeedSnapshot.new);

                // RetryWhenStream only retries errors. A clean remote close also
                // interrupts the live feed and needs a new connection.
                throw StateError('Hyperliquid closed the price stream');
              } finally {
                try {
                  await channel.sink.close();
                } catch (error, stackTrace) {
                  log(
                    'Could not close the price WebSocket',
                    error: error,
                    stackTrace: stackTrace,
                  );
                }
              }
            },
            (error, stackTrace) {
              final delay = Duration(seconds: (1 << attempt).clamp(1, 60));
              if (attempt < 6) attempt++;
              log(
                'Retrying the price stream in ${delay.inSeconds}s',
                error: error,
              );
              if (!controller.isClosed) {
                controller.add(const PriceFeedReconnecting());
              }
              return Rx.timer(null, delay);
            },
          ).listen(
            controller.add,
            onError: controller.addError,
            onDone: controller.close,
          );

      controller.onCancel = subscription.cancel;
    });
  }
}
