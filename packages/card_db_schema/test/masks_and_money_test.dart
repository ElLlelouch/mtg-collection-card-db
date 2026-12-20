import 'package:card_db_schema/card_db_schema.dart';
import 'package:test/test.dart';

void main() {
  group('ColorMask', () {
    test('aller-retour dans l\'ordre WUBRG', () {
      final mask = ColorMask.fromSymbols(['G', 'W', 'U']);
      expect(mask, ColorMask.white | ColorMask.blue | ColorMask.green);
      expect(ColorMask.toSymbols(mask), ['W', 'U', 'G']);
    });

    test('incolore', () {
      expect(ColorMask.fromSymbols([]), 0);
      expect(ColorMask.toSymbols(0), isEmpty);
    });

    test('inclusion d\'identité couleur', () {
      final ub = ColorMask.fromSymbols(['U', 'B']);
      expect(ColorMask.isSubsetOf(ColorMask.blue, ub), isTrue);
      expect(ColorMask.isSubsetOf(0, ub), isTrue);
      expect(ColorMask.isSubsetOf(ColorMask.red | ColorMask.blue, ub), isFalse);
    });

    test('symbole inconnu', () {
      expect(() => ColorMask.fromSymbols(['C']), throwsFormatException);
    });
  });

  group('FinishMask', () {
    test('conversion et test', () {
      final mask = FinishMask.fromNames(['nonfoil', 'etched']);
      expect(FinishMask.has(mask, FinishMask.etched), isTrue);
      expect(FinishMask.has(mask, FinishMask.foil), isFalse);
    });

    test('finition inconnue', () {
      expect(() => FinishMask.fromNames(['glossy']), throwsFormatException);
    });
  });

  group('parseCents', () {
    test('formats acceptés', () {
      expect(parseCents(null), isNull);
      expect(parseCents('1.92'), 192);
      expect(parseCents('0.05'), 5);
      expect(parseCents('12.5'), 1250);
      expect(parseCents('3'), 300);
      expect(parseCents('1234.00'), 123400);
    });

    test('formats refusés', () {
      for (final bad in ['', '-1.00', '1.234', 'abc', '1,50']) {
        expect(() => parseCents(bad), throwsFormatException, reason: bad);
      }
    });
  });
}
