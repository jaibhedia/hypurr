import 'package:flutter/material.dart';

class AssetPriceCard extends StatelessWidget {
  final String assetName;
  final String price;
  final bool isStale;

  const AssetPriceCard({
    super.key,
    required this.assetName,
    required this.price,
    this.isStale = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final staleColor = theme.brightness == Brightness.dark
        ? Colors.amberAccent
        : Colors.amber.shade900;
    final badgeColor = isStale ? staleColor : Colors.greenAccent;
    final badgeBackground = (isStale ? Colors.amber : Colors.greenAccent)
        .withAlpha(26);
    final badgeLabel = isStale ? 'Stale' : 'Live';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.surfaceContainerHighest.withAlpha(102),
            theme.colorScheme.surfaceContainerHighest.withAlpha(26),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: theme.colorScheme.outline.withAlpha(13),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildIcon(assetName, theme),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  assetName,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  'Hyperliquid',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${_formatPrice(price)}',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  fontFamily: 'monospace',
                  color: isStale ? theme.colorScheme.onSurfaceVariant : null,
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: badgeBackground,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  badgeLabel,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: badgeColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIcon(String name, ThemeData theme) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primaryContainer,
            theme.colorScheme.secondaryContainer,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase(),
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onPrimaryContainer,
          ),
        ),
      ),
    );
  }

  String _formatPrice(String price) {
    try {
      final p = double.parse(price);
      if (p >= 1000) {
        return p.toStringAsFixed(2);
      } else if (p >= 1) {
        return p.toStringAsFixed(4);
      } else {
        return p.toStringAsFixed(6);
      }
    } catch (_) {
      return price;
    }
  }
}
