import 'dart:io';
import 'dart:convert';
import 'dart:math';

void main() {
  final line = stdin.readLineSync(encoding: utf8);
  if (line == null) return;
  final p = line.trim().split(RegExp(r'\s+'));
  final A = double.parse(p[0]);
  final B = double.parse(p[1]);
  final C = double.parse(p[2]);

  final delta = B * B - 4 * A * C;
  if (A == 0 || delta < 0) {
    print('Impossivel calcular');
    return;
  }
  final sqrtD = sqrt(delta);
  final r1 = (-B + sqrtD) / (2 * A);
  final r2 = (-B - sqrtD) / (2 * A);
  print('R1 = ${r1.toStringAsFixed(5)}');
  print('R2 = ${r2.toStringAsFixed(5)}');
}
