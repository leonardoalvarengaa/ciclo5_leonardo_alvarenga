import 'dart:io';
import 'dart:convert';

int intCuberootFloor(int v) {
  int lo = 0, hi = 1000000;
  while (lo <= hi) {
    final mid = (lo + hi) >> 1;
    final m3 = mid * mid * mid;
    if (m3 == v) return mid;
    if (m3 < v) {
      lo = mid + 1;
    } else {
      hi = mid - 1;
    }
  }
  return hi; // floor da raiz cúbica
}

void main() {
  final results = <int>[];

  while (true) {
    final line = stdin.readLineSync(encoding: utf8);
    if (line == null) break;
    final s = line.trim();
    if (s.isEmpty) continue;

    final p = s.split(RegExp(r'\s+'));
    if (p.length != 3) continue;

    final A = int.parse(p[0]);
    final B = int.parse(p[1]);
    final C = int.parse(p[2]);

    if (A == 0 && B == 0 && C == 0) break;

    final V = A * B * C; // até 1000^3 = 1e9, cabe em int
    results.add(intCuberootFloor(V));
  }

  for (final r in results) {
    print(r); // inclui \n em todas as linhas, inclusive a última
  }
}
