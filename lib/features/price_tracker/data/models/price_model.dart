import 'package:hypurr/features/price_tracker/domain/entities/prices.dart';

/// Data-layer model for the Hyperliquid `allMids` WebSocket subscription.
///
/// The raw WebSocket message arrives as:
/// ```json
/// {
///   "channel": "allMids",
///   "data": {
///     "mids": {
///       "BTC": "67432.5",
///       "ETH": "3210.0",
///       "@1": "1.002"
///     }
///   }
/// }
/// ```
/// This model parses the `data` object and maps it to the [AllMids] entity.
class AllMidsModel extends AllMids {
  const AllMidsModel({required super.mids});

  /// Constructs an [AllMidsModel] from the `data` field of the WebSocket frame.
  ///
  /// Expects a JSON object of the shape: `{ "mids": { "<coin>": "<price>", ... } }`
  factory AllMidsModel.fromJson(Map<String, dynamic> json) {
    final rawMids = json['mids'] as Map<String, dynamic>? ?? {};
    return AllMidsModel(
      mids: rawMids.map((key, value) => MapEntry(key, value.toString())),
    );
  }

  /// Converts this model back to a JSON-serialisable map.
  Map<String, dynamic> toJson() => {'mids': mids};

  /// Converts this model to the domain entity.
  AllMids toEntity() => AllMids(mids: mids);
}
