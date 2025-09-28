import 'dart:io';
import 'dart:convert';

bool ehVogal(String c) {
  const v = 'aeiouAEIOU';
  return v.contains(c);
}

void main() {
  final firstLine = stdin.readLineSync(encoding: utf8);
  if (firstLine == null) return;
  final N = int.parse(firstLine.trim());

  for (var i = 0; i < N; i++) {
    final line = stdin.readLineSync(encoding: utf8);
    if (line == null) break;
    final sobrenome = line.trim();
    if (sobrenome.isEmpty) {
      print('$sobrenome facil');
      continue;
    }
    
    var maxCons = 0;
    var cur = 0;
    for (final ch in sobrenome.runes) {
      final c = String.fromCharCode(ch);
      if (RegExp(r'[A-Za-z]').hasMatch(c) && !ehVogal(c)) {
        cur++;
      } else {
        cur = 0;
      }
      if (cur > maxCons) {
        maxCons = cur;
      }
    }
    
    if (maxCons >= 3) {
      print('$sobrenome nao eh facil');
    } else {
      print('$sobrenome facil');
    }
  }
}