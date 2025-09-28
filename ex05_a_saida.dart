import 'dart:io';
import 'dart:convert';

void main() {
  final first = stdin.readLineSync(encoding: utf8);
  if (first == null) return;
  final C = int.parse(first.trim());
  for (var i = 0; i < C; i++) {
    // ignora a linha de entrada correspondente, se existir
    stdin.readLineSync(encoding: utf8);
    print('gzuz');
  }
}
