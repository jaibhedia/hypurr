import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hypurr/features/price_tracker/presentation/widgets/asset_price_card.dart';

void main() {
  testWidgets('formats prices below 1 to six decimal places', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AssetPriceCard(assetName: 'BTC', price: '0.25'),
        ),
      ),
    );

    expect(find.text(r'$0.250000'), findsOneWidget);
  });

  testWidgets('formats prices just below 1 to six decimal places', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AssetPriceCard(assetName: 'BTC', price: '0.9999'),
        ),
      ),
    );

    expect(find.text(r'$0.999900'), findsOneWidget);
  });

  testWidgets('formats price at 1 to four decimal places', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AssetPriceCard(assetName: 'BTC', price: '1'),
        ),
      ),
    );

    expect(find.text(r'$1.0000'), findsOneWidget);
  });

  testWidgets('formats prices between 1 and 1000 to four decimal places', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AssetPriceCard(assetName: 'BTC', price: '25'),
        ),
      ),
    );

    expect(find.text(r'$25.0000'), findsOneWidget);
  });

  testWidgets('formats prices just below 1000 to four decimal places', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AssetPriceCard(assetName: 'BTC', price: '999.99'),
        ),
      ),
    );

    expect(find.text(r'$999.9900'), findsOneWidget);
  });

  testWidgets('formats price at 1000 to two decimal places', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AssetPriceCard(assetName: 'BTC', price: '1000'),
        ),
      ),
    );

    expect(find.text(r'$1000.00'), findsOneWidget);
  });

  testWidgets('formats prices above 1000 to two decimal places', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AssetPriceCard(assetName: 'BTC', price: '1500'),
        ),
      ),
    );

    expect(find.text(r'$1500.00'), findsOneWidget);
  });
}
