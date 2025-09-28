import 'dart:io';
import 'dart:convert';

void main() {
  const mapa = {
    61: 'Brasilia',
    71: 'Salvador',
    11: 'Sao Paulo',
    21: 'Rio de Janeiro',
    32: 'Juiz de Fora',
    19: 'Campinas',
    27: 'Vitoria',
    31: 'Belo Horizonte',
  };

  final line = stdin.readLineSync(encoding: utf8);
  if (line == null) return;
  final ddd = int.parse(line.trim());
  if (mapa.containsKey(ddd)) {
    print(mapa[ddd]);
  } else {
    print('DDD nao cadastrado');
  }
}
