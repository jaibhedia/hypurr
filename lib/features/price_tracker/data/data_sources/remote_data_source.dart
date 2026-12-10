import 'dart:convert';
import 'dart:developer';
import 'package:hypurr/core/websocket.dart';
import 'package:hypurr/features/price_tracker/data/models/price_model.dart';
import 'package:rxdart/rxdart.dart';

class RemoteDataSource {
  final WebsocketService _websocketService;

  RemoteDataSource(this._websocketService);
  Stream<AllMidsModel> connectToStream() {
    var attempt = 0;
    // Retry when streams help us write the retry logic
    return RetryWhenStream(
      () {
        // defer only connects to stream when there's a listner
        // We converted to async* to handle UnhanledException which was caused by channel.sink when the channel was not ready, which needed to be awaited
        return Rx.defer(() async* {
          try {
            final channel = _websocketService.connect();

            await channel.ready;
            log("Connected ✅");

            // MUST send this to start receiving data
            channel.sink.add(
              '{"method": "subscribe", "subscription": {"type": "allMids"}}',
            );

            yield* channel.stream
                .map((event) {
                  final Map<String, dynamic> json = jsonDecode(event as String);

                  // Only parse if it's the actual price data channel
                  if (json['channel'] == 'allMids') {
                    return AllMidsModel.fromJson(json['data']);
                  }
                  return null;
                })
                .whereType<
                  AllMidsModel
                >() // Filters out the nulls (like the sub ack)
                .timeout(
                  const Duration(seconds: 5),
                  onTimeout: (sink) {
                    log("Timeout → reconnecting");
                    sink.addError("Timeout");
                  },
                )
                .sampleTime(const Duration(seconds: 1))
                .doOnData((_) {
                  log("Data received");
                  attempt = 0; // reset on successful data
                })
                .doOnError((e, _) => log("Error: $e"))
                .doOnDone(() => log("Connection closed"));
          } catch (e) {
            log("Connect failed: $e");
            yield* Stream.error(e);
          }
        });
      },
      (error, stackTrace) {
        final delay = Duration(seconds: (1 << attempt).clamp(1, 60));
        attempt++;

        log("Error in stream: $error");
        return Rx.timer(null, delay);
      },
    );
  }
}
