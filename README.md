# super-duper-waffle

## Balanced Brackets

Implementation: `balancedBrackets(String input)` in `balanced_brackets.dart`.

### Complexity (Answer No. 2)
Let `n` be the length of the input string (including whitespace).

- **Time complexity: O(n)**  
  We scan the string once. Each character does O(1) work:
  - opening bracket: push to stack (O(1))
  - closing bracket: compare + pop from stack (O(1))
  - whitespace: skipped (O(1))

- **Space complexity: O(n)** (worst case)  
  In the worst case the string is all opening brackets, e.g. `"((((((("`, so the stack holds up to `n` items.  
  (More precisely: O(d) where `d` is the maximum nesting depth, and `d ≤ n`.)

### Run
- `dart run balanced_brackets.dart`
- `dart run highest_palindrome.dart`
- `dart run weighted_strings.dart`
