import 'package:flutter_test/flutter_test.dart';
import 'package:hypurr/features/price_tracker/data/models/price_model.dart';

void main() {
  group('AllMidsModel.fromJson', () {
    test('preserves BTC, ETH and raw spot ID symbols', () {
      final model = AllMidsModel.fromJson({
        'mids': {'BTC': '67432.5', 'ETH': '3210.0', '@1': '1.002'},
      });

      expect(model.mids, {'BTC': '67432.5', 'ETH': '3210.0', '@1': '1.002'});
    });

    test('preserves string prices', () {
      final model = AllMidsModel.fromJson({
        'mids': {'BTC': '67432.5'},
      });

      expect(model.mids['BTC'], '67432.5');
    });

    test('converts integer numeric prices to strings', () {
      final model = AllMidsModel.fromJson({
        'mids': {'BTC': 67000},
      });

      expect(model.mids['BTC'], '67000');
    });

    test('converts decimal numeric prices to strings', () {
      final model = AllMidsModel.fromJson({
        'mids': {'ETH': 3210.125},
      });

      expect(model.mids['ETH'], '3210.125');
    });

    test('returns an empty map when mids is missing', () {
      final model = AllMidsModel.fromJson({});

      expect(model.mids, isEmpty);
    });

    test('returns an empty map when mids is null', () {
      final model = AllMidsModel.fromJson({'mids': null});

      expect(model.mids, isEmpty);
    });

    test('returns an empty map when mids is empty', () {
      final model = AllMidsModel.fromJson({'mids': <String, dynamic>{}});

      expect(model.mids, isEmpty);
    });
  });
}
