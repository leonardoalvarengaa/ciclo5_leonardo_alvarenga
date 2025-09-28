import 'dart:io';
import 'dart:convert';

void main() {
  final first = stdin.readLineSync(encoding: utf8);
  if (first == null) return;
  final N = int.parse(first.trim());

  final vals = <double>[];
  while (vals.length < N) {
    final line = stdin.readLineSync(encoding: utf8);
    if (line == null) break;
    for (final s in line.trim().split(RegExp(r'\s+'))) {
      if (s.isEmpty) continue;
      vals.add(double.parse(s));
      if (vals.length == N) break;
    }
  }

  vals.sort();
  final med = vals[N ~/ 2];
  var cost = 0.0;
  for (final v in vals) {
    cost += (v - med).abs();
  }
  print(cost.toStringAsFixed(2));
}
