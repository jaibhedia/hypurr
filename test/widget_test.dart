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
    final prices = StreamController<AllMids>.broadcast();
    final repository = _FakePriceRepository(prices.stream);
    sl.registerFactory<PriceBloc>(
      () => PriceBloc(SubscribeToStream(repository)),
    );
    addTearDown(() async {
      await prices.close();
      await sl.reset();
    });

    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('Hypurr'), findsOneWidget);
    expect(find.text('Connecting to Hyperliquid...'), findsOneWidget);

    prices.add(
      const AllMids(mids: {'ETH': '3000', 'BTC': '67000', '@1': '1.02'}),
    );
    await tester.pumpAndSettle();

    expect(find.text('Connecting to Hyperliquid...'), findsNothing);
    expect(find.text('BTC'), findsOneWidget);
    expect(find.text('ETH'), findsOneWidget);
    expect(find.text(r'$67000.00'), findsOneWidget);
    expect(find.text('@1'), findsNothing);
  });
}

final class _FakePriceRepository implements PriceRepository {
  _FakePriceRepository(this.prices);

  final Stream<AllMids> prices;

  @override
  Either<Failure, Stream<AllMids>> subscribeToStream() => right(prices);
}
