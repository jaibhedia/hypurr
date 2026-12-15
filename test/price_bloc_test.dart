import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hypurr/core/use_case.dart';
import 'package:hypurr/features/price_tracker/domain/entities/prices.dart';
import 'package:hypurr/features/price_tracker/domain/repository/price_repository.dart';
import 'package:hypurr/features/price_tracker/domain/usecases/subscribe_to_stream.dart';
import 'package:hypurr/features/price_tracker/presentation/bloc/price_bloc.dart';

void main() {
  test(
    'Emits live, reconnecting with last prices, and recovered states',
    () async {
      final feed = StreamController<PriceFeedEvent>();
      final bloc = PriceBloc(
        SubscribeToStream(_FakePriceRepository(feed.stream)),
      );
      addTearDown(() async {
        await bloc.close();
        await feed.close();
      });

      final firstSnapshot = const AllMids(mids: {'BTC': '67000'});
      final recoveredSnapshot = const AllMids(mids: {'BTC': '67500'});

      final expectations = expectLater(
        bloc.stream,
        emitsInOrder([
          isA<StartingPriceStreamState>(),
          isA<PriceStreamActiveState>().having(
            (state) => state.priceStreamData.priceFor('BTC'),
            'BTC live price',
            '67000',
          ),
          isA<PriceStreamReconnectingState>().having(
            (state) => state.priceStreamData.priceFor('BTC'),
            'BTC cached stale price',
            '67000',
          ),
          isA<PriceStreamActiveState>().having(
            (state) => state.priceStreamData.priceFor('BTC'),
            'BTC recovered price',
            '67500',
          ),
        ]),
      );

      bloc.add(SubscribeToPriceStream());
      await pumpEventQueue();

      // Reconnecting before first snapshot stays in StartingPriceStreamState.
      feed.add(const PriceFeedReconnecting());
      await pumpEventQueue();

      feed.add(PriceFeedSnapshot(firstSnapshot));
      await pumpEventQueue();

      // Duplicate reconnecting events do not clear cached prices or duplicate state.
      feed.add(const PriceFeedReconnecting());
      feed.add(const PriceFeedReconnecting());
      await pumpEventQueue();

      feed.add(PriceFeedSnapshot(recoveredSnapshot));
      await expectations;
    },
  );
}

final class _FakePriceRepository implements PriceRepository {
  _FakePriceRepository(this.feed);

  final Stream<PriceFeedEvent> feed;

  @override
  Either<Failure, Stream<PriceFeedEvent>> subscribeToStream() => right(feed);
}
