import 'dart:io';
import 'dart:convert';
import 'dart:math';

class DSU {
  final List<int> p;
  final List<int> r;
  DSU(int n) : p = List<int>.generate(n, (i) => i), r = List<int>.filled(n, 0);

  int find(int x) => p[x] == x ? x : p[x] = find(p[x]);

  bool union(int a, int b) {
    a = find(a); b = find(b);
    if (a == b) return false;
    if (r[a] < r[b]) {
      final t = a; a = b; b = t;
    }
    p[b] = a;
    if (r[a] == r[b]) r[a]++;
    return true;
  }
}

void main() {
  final first = stdin.readLineSync(encoding: utf8);
  if (first == null) return;
  final N = int.parse(first.trim());

  final xs = <double>[], ys = <double>[];
  for (var i = 0; i < N; i++) {
    final line = stdin.readLineSync(encoding: utf8);
    if (line == null) return;
    final parts = line.trim().split(RegExp(r'\s+'));
    xs.add(double.parse(parts[0]));
    ys.add(double.parse(parts[1]));
  }

  final edges = <List<double>>[]; // [w, u.toDouble(), v.toDouble()]
  for (var i = 0; i < N; i++) {
    for (var j = i + 1; j < N; j++) {
      final dx = xs[i] - xs[j];
      final dy = ys[i] - ys[j];
      final w = sqrt(dx * dx + dy * dy);
      edges.add([w, i.toDouble(), j.toDouble()]);
  }
  }
  edges.sort((a, b) => a[0].compareTo(b[0]));

  final dsu = DSU(N);
  var total = 0.0;
  var used = 0;
  for (final e in edges) {
    final u = e[1].toInt();
    final v = e[2].toInt();
    if (dsu.union(u, v)) {
      total += e[0];
      used++;
      if (used == N - 1) break;
    }
  }

  print(total.toStringAsFixed(2));
}
