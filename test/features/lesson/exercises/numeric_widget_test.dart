import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tangent/data/models/exercise.dart';
import 'package:tangent/features/lesson/exercises/numeric_widget.dart';

import '../../../helpers/theme_wrap.dart';

ExerciseNumeric _ex() => ExerciseNumeric(
      id: 'n1',
      topicId: 't1',
      promptMd: 'What is the derivative of x^2 at x=3?',
      expected: 6,
      tolerance: 0.01,
      explanationMd: 'd/dx x^2 = 2x.',
    );

void main() {
  testWidgets('typing fires onChanged with the typed string',
      (WidgetTester tester) async {
    String got = '';
    await tester.pumpWidget(wrap(NumericWidget(
      exercise: _ex(),
      value: '',
      graded: false,
      lastCorrect: null,
      onChanged: (String v) => got = v,
    )));

    await tester.enterText(find.byType(TextField), '6');
    expect(got, equals('6'));
  });

  testWidgets('non-numeric characters are filtered',
      (WidgetTester tester) async {
    String got = '';
    await tester.pumpWidget(wrap(NumericWidget(
      exercise: _ex(),
      value: '',
      graded: false,
      lastCorrect: null,
      onChanged: (String v) => got = v,
    )));

    // Letters and symbols outside [0-9eE+\-.,] are filtered by the
    // FilteringTextInputFormatter.
    await tester.enterText(find.byType(TextField), 'abc6.0xyz');
    expect(got, equals('6.0'));
  });

  testWidgets('graded=true disables the field', (WidgetTester tester) async {
    await tester.pumpWidget(wrap(NumericWidget(
      exercise: _ex(),
      value: '6',
      graded: true,
      lastCorrect: true,
      onChanged: (_) {},
    )));
    final TextField field =
        tester.widget<TextField>(find.byType(TextField));
    expect(field.enabled, isFalse);
  });
}
