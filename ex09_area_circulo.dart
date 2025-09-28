import 'dart:io';
import 'dart:convert';
void main() {
  final line = stdin.readLineSync(encoding: utf8);
  if (line == null) return;
  final R = double.parse(line.trim());
  const pi = 3.14159;
  final area = pi * R * R;
  print('A=${area.toStringAsFixed(4)}');
}