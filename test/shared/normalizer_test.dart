import 'package:flutter_test/flutter_test.dart';
import 'package:tangent/shared/utils/normalizer.dart';

void main() {
  group('normalize', () {
    test('whitespace collapses runs and trims', () {
      expect(
        normalize('  a   b  c  ', <String>['whitespace']),
        'a b c',
      );
    });
    test('quote_style maps double to single', () {
      expect(
        normalize('"hi" and "there"', <String>['quote_style']),
        "'hi' and 'there'",
      );
    });
    test('trailing_semicolon dropped', () {
      expect(
        normalize('return x;', <String>['trailing_semicolon']),
        'return x',
      );
      expect(
        normalize('return x ;  ', <String>['trailing_semicolon']),
        'return x',
      );
    });
    test('all three composed', () {
      expect(
        normalize(
          '  print(  "hi"  );  ',
          <String>['whitespace', 'quote_style', 'trailing_semicolon'],
        ),
        "print( 'hi' )",
      );
    });
    test('unknown normalizer is a no-op', () {
      expect(normalize('hello', <String>['nope']), 'hello');
    });
  });
}
