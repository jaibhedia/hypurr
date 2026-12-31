import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hypurr/features/price_tracker/domain/entities/prices.dart';
import 'package:hypurr/features/price_tracker/presentation/widgets/price_list.dart';

void main() {
  group('PriceList', () {
    testWidgets('shows empty state when price map is empty', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PriceList(mids: AllMids(mids: {})),
          ),
        ),
      );

      expect(find.text('No price data available right now!'), findsOneWidget);
    });

    testWidgets('shows empty state when map contains only hidden IDs', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PriceList(mids: AllMids(mids: {'@1': '1.02', '@2': '1.05'})),
          ),
        ),
      );

      expect(find.text('No price data available right now!'), findsOneWidget);
      expect(find.text('@1'), findsNothing);
      expect(find.text('@2'), findsNothing);
    });

    testWidgets('shows valid price cards when assets are available', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PriceList(
              mids: AllMids(mids: {'BTC': '67000', 'ETH': '3000'}),
            ),
          ),
        ),
      );

      expect(find.text('BTC'), findsOneWidget);
      expect(find.text('ETH'), findsOneWidget);
      expect(find.text('No price data available right now!'), findsNothing);
    });

    testWidgets('shows valid assets in sorted order and hides special IDs', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PriceList(
              mids: AllMids(
                mids: {
                  'ZOO': '10',
                  'BTC': '67000',
                  'SOL': '150',
                  '@1': '1.02',
                  'ETH': '3000',
                  'ADA': '0.5',
                },
              ),
            ),
          ),
        ),
      );

      expect(find.text('BTC'), findsOneWidget);
      expect(find.text('ETH'), findsOneWidget);
      expect(find.text('ADA'), findsOneWidget);
      expect(find.text('SOL'), findsOneWidget);
      expect(find.text('ZOO'), findsOneWidget);

      expect(find.text('@1'), findsNothing);
      expect(find.text('No price data available right now!'), findsNothing);

      final btcPosition = tester.getTopLeft(find.text('BTC')).dy;
      final ethPosition = tester.getTopLeft(find.text('ETH')).dy;
      final adaPosition = tester.getTopLeft(find.text('ADA')).dy;
      final solPosition = tester.getTopLeft(find.text('SOL')).dy;
      final zooPosition = tester.getTopLeft(find.text('ZOO')).dy;

      expect(btcPosition, lessThan(ethPosition));
      expect(ethPosition, lessThan(adaPosition));
      expect(adaPosition, lessThan(solPosition));
      expect(solPosition, lessThan(zooPosition));
    });
  });
}
