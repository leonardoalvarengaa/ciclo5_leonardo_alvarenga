import 'dart:io';
import 'dart:convert';

void main() {
  final tLine = stdin.readLineSync(encoding: utf8);
  if (tLine == null) return;
  final T = int.parse(tLine.trim());

  final results = <String>[];

  for (var i = 0; i < T; i++) {
    final line = stdin.readLineSync(encoding: utf8);
    if (line == null) return;
    final parts = line.trim().split(RegExp(r'\s+'));
    final C = int.parse(parts[0]);
    final D = int.parse(parts[1]);

    if (C + D == 0) {
      results.add("0");
    } else {
      final total = BigInt.from(26).pow(C) * BigInt.from(10).pow(D);
      results.add(total.toString());
    }
  }

  for (final r in results) {
    print(r); // garante newline final
  }
}
