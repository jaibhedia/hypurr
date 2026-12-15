import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hypurr/core/di.dart';
import 'package:hypurr/core/use_case.dart';
import 'package:hypurr/features/price_tracker/domain/entities/prices.dart';
import 'package:hypurr/features/price_tracker/domain/repository/price_repository.dart';
import 'package:hypurr/features/price_tracker/domain/usecases/subscribe_to_stream.dart';
import 'package:hypurr/features/price_tracker/presentation/bloc/price_bloc.dart';
import 'package:hypurr/main.dart';

void main() {
  testWidgets('Shows live prices after connecting', (tester) async {
    final feed = StreamController<PriceFeedEvent>.broadcast();
    final repository = _FakePriceRepository(feed.stream);
    sl.registerFactory<PriceBloc>(
      () => PriceBloc(SubscribeToStream(repository)),
    );
    addTearDown(() async {
      await feed.close();
      await sl.reset();
    });

    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('Hypurr'), findsOneWidget);
    expect(find.text('Connecting to Hyperliquid...'), findsOneWidget);

    feed.add(
      const PriceFeedSnapshot(
        AllMids(mids: {'ETH': '3000', 'BTC': '67000', '@1': '1.02'}),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Connecting to Hyperliquid...'), findsNothing);
    expect(find.text('BTC'), findsOneWidget);
    expect(find.text('ETH'), findsOneWidget);
    expect(find.text(r'$67000.00'), findsOneWidget);
    expect(find.text('Live'), findsNWidgets(2));
    expect(find.text('@1'), findsNothing);
  });

  testWidgets('Keeps initial loading state if interrupted before snapshot', (
    tester,
  ) async {
    final feed = StreamController<PriceFeedEvent>.broadcast();
    final repository = _FakePriceRepository(feed.stream);
    sl.registerFactory<PriceBloc>(
      () => PriceBloc(SubscribeToStream(repository)),
    );
    addTearDown(() async {
      await feed.close();
      await sl.reset();
    });

    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('Connecting to Hyperliquid...'), findsOneWidget);

    feed.add(const PriceFeedReconnecting());
    await tester.pump();
    await tester.pump();

    expect(find.text('Connecting to Hyperliquid...'), findsOneWidget);
    expect(
      find.text('Reconnecting to Hyperliquid... Showing last known prices'),
      findsNothing,
    );
    expect(find.text('Stale'), findsNothing);

    feed.add(const PriceFeedSnapshot(AllMids(mids: {'BTC': '67000'})));
    await tester.pumpAndSettle();

    expect(find.text('Connecting to Hyperliquid...'), findsNothing);
    expect(find.text(r'$67000.00'), findsOneWidget);
    expect(find.text('Live'), findsOneWidget);
  });

  testWidgets(
    'Shows stale prices while reconnecting and restores live state on recovery',
    (tester) async {
      final feed = StreamController<PriceFeedEvent>.broadcast();
      final repository = _FakePriceRepository(feed.stream);
      sl.registerFactory<PriceBloc>(
        () => PriceBloc(SubscribeToStream(repository)),
      );
      addTearDown(() async {
        await feed.close();
        await sl.reset();
      });

      await tester.pumpWidget(const MyApp());
      await tester.pump();

      // Live state
      feed.add(
        const PriceFeedSnapshot(AllMids(mids: {'BTC': '67000', 'ETH': '3000'})),
      );
      await tester.pumpAndSettle();

      expect(find.text(r'$67000.00'), findsOneWidget);
      expect(find.text(r'$3000.00'), findsOneWidget);
      expect(find.text('Live'), findsNWidgets(2));
      expect(find.text('Stale'), findsNothing);
      expect(
        find.text('Reconnecting to Hyperliquid... Showing last known prices'),
        findsNothing,
      );

      // Interrupted state: keep last known prices visible and mark them stale
      feed.add(const PriceFeedReconnecting());
      await tester.pump();
      await tester.pump();

      expect(
        find.text('Reconnecting to Hyperliquid... Showing last known prices'),
        findsOneWidget,
      );
      expect(find.text(r'$67000.00'), findsOneWidget);
      expect(find.text(r'$3000.00'), findsOneWidget);
      expect(find.text('Stale'), findsNWidgets(2));
      expect(find.text('Live'), findsNothing);

      // Recovered state: new snapshot restores live UI
      feed.add(
        const PriceFeedSnapshot(AllMids(mids: {'BTC': '67500', 'ETH': '3100'})),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Reconnecting to Hyperliquid... Showing last known prices'),
        findsNothing,
      );
      expect(find.text(r'$67500.00'), findsOneWidget);
      expect(find.text(r'$3100.00'), findsOneWidget);
      expect(find.text('Live'), findsNWidgets(2));
      expect(find.text('Stale'), findsNothing);
    },
  );
}

final class _FakePriceRepository implements PriceRepository {
  _FakePriceRepository(this.feed);

  final Stream<PriceFeedEvent> feed;

  @override
  Either<Failure, Stream<PriceFeedEvent>> subscribeToStream() => right(feed);
}
