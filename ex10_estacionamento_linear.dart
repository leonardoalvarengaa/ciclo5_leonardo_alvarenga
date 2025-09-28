import 'dart:io';
import 'dart:convert';

class Carro {
  int chegada;
  int saida;
  Carro(this.chegada, this.saida);
}

void main() {
  while (true) {
    final header = stdin.readLineSync(encoding: utf8);
    if (header == null) break;
    
    final parts = header.trim().split(RegExp(r'\s+'));
    if (parts.length < 2) continue;

    final N = int.parse(parts[0]);
    final K = int.parse(parts[1]);

    if (N == 0 && K == 0) break;

    List<Carro> carros = [];
    for (var i = 0; i < N; i++) {
      final line = stdin.readLineSync(encoding: utf8);
      if (line == null) break;
      final tempos = line.trim().split(RegExp(r'\s+'));
      carros.add(Carro(int.parse(tempos[0]), int.parse(tempos[1])));
    }

    
    carros.sort((a, b) => a.chegada.compareTo(b.chegada));

    var possivel = true;
    List<Carro> estacionamento = []; 

    for (final carroAtual in carros) {
      
      while (estacionamento.isNotEmpty && estacionamento.last.saida <= carroAtual.chegada) {
        estacionamento.removeLast();
      }

      
      if (estacionamento.length == K) {
        possivel = false;
        break;
      }

      
      if (estacionamento.isNotEmpty && carroAtual.saida > estacionamento.last.saida) {
        possivel = false;
        break;
      }
      
      estacionamento.add(carroAtual);
    }

    if (possivel) {
      print('Sim');
    } else {
      print('Nao');
    }
  }
}