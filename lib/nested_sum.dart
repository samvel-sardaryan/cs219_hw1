void main() {
  final data = [
    1,
    [2, 3, 4],
    {'a': 5, 'b': ["ab", 7]},
    (first: 8, second: "c"),
    {'c': (first: 10, second: ["xy", 12])},
    "z",
    13.5,
    [14, {'d': 15, 'e': (first: "p", second: 17)}],
  ];

  final total = sumNested(data);
  print("Total sum: $total");
}

int sumNested(dynamic obj) {
  return switch (obj) {
    int n => n,
    double d => d.floor(),
    String s => sumAscii(s),
    List<dynamic> l => sumSpecialList(l),
    Map<dynamic, dynamic> m => m.values.map(sumNested).fold(0, (a, b) => a + b),
    (var a, var b) => sumPair((a, b)),
    (first: var a, second: var b) => sumPair((a, b)),
    _ => 0,
  };
}

int sumAscii(String s) {
  var total = 0;
  for (final ch in s.codeUnits) {
    total += ch;
  }
  return total;
}

int sumSpecialList(List<dynamic> list) {
  var total = 0;
  for (final element in list) {
    total += sumNested(element);
  }
  return total;
}

int sumPair((dynamic, dynamic) pair) {
  var (first, second) = pair;
  return sumNested(first) + sumNested(second);
}
