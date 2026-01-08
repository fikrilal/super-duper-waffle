String balancedBrackets(String input) {
  final stack = <String>[];
  const closingToOpening = {')': '(', ']': '[', '}': '{'};

  for (var i = 0; i < input.length; i++) {
    final ch = input[i];

    if (ch == ' ' || ch == '\n' || ch == '\t' || ch == '\r') continue;

    if (ch == '(' || ch == '[' || ch == '{') {
      stack.add(ch);
      continue;
    }

    final expectedOpening = closingToOpening[ch];
    if (expectedOpening == null) return 'NO';
    if (stack.isEmpty) return 'NO';
    if (stack.removeLast() != expectedOpening) return 'NO';
  }

  return stack.isEmpty ? 'YES' : 'NO';
}

void main() {
  const examples = ['{ [ ( ) ] }', '{ [ ( ] ) }', '{ ( ( [ ] ) [ ] ) [ ] }'];

  for (final s in examples) {
    print('${balancedBrackets(s)}  ->  $s');
  }
}
