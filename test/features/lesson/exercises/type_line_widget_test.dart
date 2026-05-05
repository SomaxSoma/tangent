import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tangent/data/models/exercise.dart';
import 'package:tangent/features/lesson/exercises/type_line_widget.dart';

import '../../../helpers/theme_wrap.dart';

ExerciseTypeLine _ex() => ExerciseTypeLine(
      id: 'tl1',
      topicId: 't1',
      promptMd: 'Type the canonical pandas import.',
      expected: 'import pandas as pd',
      explanationMd: 'PEP 8 + tradition.',
    );

void main() {
  testWidgets('typing fires onChanged with the value',
      (WidgetTester tester) async {
    String got = '';
    await tester.pumpWidget(wrap(TypeLineWidget(
      exercise: _ex(),
      value: '',
      graded: false,
      lastCorrect: null,
      onChanged: (String v) => got = v,
    )));

    await tester.enterText(find.byType(TextField), 'import pandas as pd');
    expect(got, equals('import pandas as pd'));
  });

  testWidgets('graded=true disables the field', (WidgetTester tester) async {
    await tester.pumpWidget(wrap(TypeLineWidget(
      exercise: _ex(),
      value: 'import pandas as pd',
      graded: true,
      lastCorrect: true,
      onChanged: (_) {},
    )));
    final TextField field =
        tester.widget<TextField>(find.byType(TextField));
    expect(field.enabled, isFalse);
  });
}
