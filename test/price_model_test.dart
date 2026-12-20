import 'package:flutter_test/flutter_test.dart';
import 'package:hypurr/features/price_tracker/data/models/price_model.dart';

void main() {
  group('AllMidsModel.fromJson', () {
    test(
      'preserves spot IDs and string precision and converts numeric prices',
      () {
        final snapshot = AllMidsModel.fromJson({
          'mids': {'BTC': '67432.500', 'ETH': 3210.25, '@1': '1.002'},
        });

        expect(snapshot.mids, {
          'BTC': '67432.500',
          'ETH': '3210.25',
          '@1': '1.002',
        });
      },
    );

    test('returns an empty price map when mids is absent', () {
      expect(AllMidsModel.fromJson({}).mids, isEmpty);
    });
  });
}
