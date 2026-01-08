List<String> weightedStrings(String s, List<int> queries) {
  final weights = <int>{};
  final aCodeUnit = 'a'.codeUnitAt(0);

  var previousCodeUnit = -1;
  var runLength = 0;

  for (final codeUnit in s.codeUnits) {
    if (codeUnit == previousCodeUnit) {
      runLength++;
    } else {
      previousCodeUnit = codeUnit;
      runLength = 1;
    }

    final letterWeight = codeUnit - aCodeUnit + 1;
    weights.add(letterWeight * runLength);
  }

  return [
    for (final q in queries) weights.contains(q) ? 'Yes' : 'No',
  ];
}

void main() {
  const s = 'abbcccd';
  const queries = [1, 3, 9, 8];
  print(weightedStrings(s, queries));
}
