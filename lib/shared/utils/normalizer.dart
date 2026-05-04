/// Normalizes a free-form code/expression string before grading.
/// Each entry of [normalizers] applies one of:
///   - "whitespace"          collapse runs of whitespace to a single space, trim
///   - "quote_style"         unify "..." and '...' (prefer single)
///   - "trailing_semicolon"  drop a trailing `;`
String normalize(String input, Iterable<String> normalizers) {
  String s = input;
  for (final n in normalizers) {
    switch (n) {
      case 'whitespace':
        s = s.replaceAll(RegExp(r'\s+'), ' ').trim();
      case 'quote_style':
        s = s.replaceAll('"', "'");
      case 'trailing_semicolon':
        s = s.replaceAll(RegExp(r'\s*;\s*$'), '');
    }
  }
  return s;
}
