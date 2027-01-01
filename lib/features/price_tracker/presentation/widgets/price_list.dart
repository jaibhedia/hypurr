import 'package:flutter/material.dart';
import 'package:hypurr/features/price_tracker/domain/entities/prices.dart';
import 'package:hypurr/features/price_tracker/presentation/widgets/asset_price_card.dart';

class PriceList extends StatelessWidget {
  final AllMids mids;
  final bool isStale;

  const PriceList({super.key, required this.mids, this.isStale = false});

  @override
  Widget build(BuildContext context) {
    final sortedKeys = mids.mids.keys
        .where((key) => !key.startsWith('@'))
        .toList();

    // Custom sort: BTC, ETH first, then alphabetical
    sortedKeys.sort((a, b) {
      if (a == 'BTC') return -1;
      if (b == 'BTC') return 1;
      if (a == 'ETH') return -1;
      if (b == 'ETH') return 1;
      return a.compareTo(b);
    });

    if (sortedKeys.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'No price data available right now!',
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: sortedKeys.length,
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemBuilder: (context, index) {
        final symbol = sortedKeys[index];
        final price = mids.mids[symbol]!;

        return AssetPriceCard(
          assetName: symbol,
          price: price,
          isStale: isStale,
        );
      },
    );
  }
}
