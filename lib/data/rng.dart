int _imul(int a, int b) {
  final aLo = a & 0xFFFF;
  final aHi = (a >>> 16) & 0xFFFF;
  final bLo = b & 0xFFFF;
  final bHi = (b >>> 16) & 0xFFFF;
  return ((aLo * bLo) + (((aLo * bHi + aHi * bLo) & 0xFFFF) << 16)) & 0xFFFFFFFF;
}

int hashSeed(String str) {
  int h = (1779033703 ^ str.length) & 0xFFFFFFFF;
  for (final cp in str.codeUnits) {
    h = _imul(h ^ cp, 3432918353) & 0xFFFFFFFF;
    h = (((h << 13) & 0xFFFFFFFF) | (h >>> 19)) & 0xFFFFFFFF;
  }
  return h >>> 0;
}

double Function() mulberry32(int seed) {
  int a = seed & 0xFFFFFFFF;
  return () {
    a = (a + 0x6D2B79F5) & 0xFFFFFFFF;
    int t = _imul(a ^ (a >>> 15), (1 | a)) & 0xFFFFFFFF;
    t = (t + _imul(t ^ (t >>> 7), (61 | t))) & 0xFFFFFFFF;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296.0;
  };
}

String todayKey() {
  final d = DateTime.now();
  return '${d.year}-${d.month}-${d.day}';
}
