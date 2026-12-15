/// Represents a snapshot of mid prices for all assets,
/// as returned by the Hyperliquid `allMids` WebSocket subscription.
///
/// The [mids] map contains coin symbol → mid price (as a string)
/// e.g. { "BTC": "67432.5", "ETH": "3210.0", "@1": "1.002" }
///
/// Spot assets appear with a `@<index>` key and are only included
/// when subscribing to the first perp dex.
class AllMids {
  /// Map of asset symbol → mid price string.
  final Map<String, String> mids;

  const AllMids({required this.mids});

  /// Returns the mid price for a given [coin] symbol, or null if not found.
  String? priceFor(String coin) => mids[coin];
}

/// Event emitted by the price feed stream to represent either a fresh price
/// snapshot or an interrupted connection that is attempting to recover.
sealed class PriceFeedEvent {
  const PriceFeedEvent();
}

/// Live snapshot of mid prices received from the feed.
final class PriceFeedSnapshot extends PriceFeedEvent {
  final AllMids mids;

  const PriceFeedSnapshot(this.mids);
}

/// Indicates that the underlying feed dropped and is reconnecting.
final class PriceFeedReconnecting extends PriceFeedEvent {
  const PriceFeedReconnecting();
}
