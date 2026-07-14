import 'package:flutter_test/flutter_test.dart';
import 'package:anglera/data/rng.dart';

void main() {
  group('hashSeed', () {
    test('returns non-negative 32-bit integer', () {
      final s = hashSeed('2024-1-1|reef|0|1');
      expect(s, greaterThanOrEqualTo(0));
      expect(s, lessThanOrEqualTo(0xFFFFFFFF));
    });

    test('same input → same output (deterministic)', () {
      expect(hashSeed('hello'), equals(hashSeed('hello')));
      expect(hashSeed('2024-6-8|mariana|3|2'), equals(hashSeed('2024-6-8|mariana|3|2')));
    });

    test('different inputs → different outputs', () {
      expect(hashSeed('a'), isNot(equals(hashSeed('b'))));
      expect(hashSeed('2024-1-1|reef|0|1'), isNot(equals(hashSeed('2024-1-1|reef|1|1'))));
    });

    test('empty string does not throw', () {
      expect(() => hashSeed(''), returnsNormally);
    });
  });

  group('mulberry32', () {
    test('returns values in [0, 1)', () {
      final rand = mulberry32(hashSeed('test|seed'));
      for (int i = 0; i < 100; i++) {
        final v = rand();
        expect(v, greaterThanOrEqualTo(0.0));
        expect(v, lessThan(1.0));
      }
    });

    test('same seed → same sequence', () {
      final seed = hashSeed('determinism-check');
      final r1 = mulberry32(seed);
      final r2 = mulberry32(seed);
      for (int i = 0; i < 20; i++) {
        expect(r1(), equals(r2()));
      }
    });

    test('advances state (no stuck value)', () {
      final rand = mulberry32(12345);
      final first = rand();
      final second = rand();
      expect(first, isNot(equals(second)));
    });

    test('different seeds → different first values', () {
      final s1 = hashSeed('seed-a');
      final s2 = hashSeed('seed-b');
      expect(mulberry32(s1)(), isNot(equals(mulberry32(s2)())));
    });
  });

  group('todayKey', () {
    test('returns YYYY-M-D format', () {
      final k = todayKey();
      expect(RegExp(r'^\d{4}-\d{1,2}-\d{1,2}$').hasMatch(k), isTrue);
    });
  });
}
