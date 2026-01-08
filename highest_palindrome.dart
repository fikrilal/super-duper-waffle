String highestPalindrome(String s, int k) {
  if (k < 0 || s.isEmpty) return '-1';
  final chars = _digitsToMutableCodeUnitsOrNull(s);
  if (chars == null) return '-1';
  final changed = List<bool>.filled(chars.length, false);

  final remainingAfterMake = _makePalindrome(
    chars,
    changed,
    0,
    chars.length - 1,
    k,
  );
  if (remainingAfterMake < 0) return '-1';

  _maximize(chars, changed, 0, chars.length - 1, remainingAfterMake);
  return String.fromCharCodes(chars);
}

List<int>? _digitsToMutableCodeUnitsOrNull(String s) {
  final out = List<int>.filled(s.length, 0);
  return _fillDigits(s, out, 0) ? out : null;
}

bool _fillDigits(String s, List<int> out, int index) {
  if (index == s.length) return true;
  final code = s.codeUnitAt(index);
  if (code < 48 || code > 57) return false;
  out[index] = code;
  return _fillDigits(s, out, index + 1);
}

int _makePalindrome(
  List<int> chars,
  List<bool> changed,
  int left,
  int right,
  int remainingChanges,
) {
  if (left >= right) return remainingChanges;

  final leftDigit = chars[left];
  final rightDigit = chars[right];

  if (leftDigit != rightDigit) {
    final maxDigit = leftDigit > rightDigit ? leftDigit : rightDigit;
    chars[left] = maxDigit;
    chars[right] = maxDigit;
    changed[left] = true;
    changed[right] = true;

    remainingChanges--;
    if (remainingChanges < 0) return -1;
  }

  return _makePalindrome(chars, changed, left + 1, right - 1, remainingChanges);
}

void _maximize(
  List<int> chars,
  List<bool> changed,
  int left,
  int right,
  int remainingChanges,
) {
  const nine = 57;

  if (left > right) return;

  if (left == right) {
    if (remainingChanges > 0) chars[left] = nine;
    return;
  }

  if (chars[left] != nine) {
    final extraCost = (changed[left] || changed[right]) ? 1 : 2;

    if (remainingChanges >= extraCost) {
      chars[left] = nine;
      chars[right] = nine;
      remainingChanges -= extraCost;
    }
  }

  _maximize(chars, changed, left + 1, right - 1, remainingChanges);
}

void main() {
  print(highestPalindrome('3943', 1));
  print(highestPalindrome('932239', 2));
  print(highestPalindrome('0011', 1));
}
