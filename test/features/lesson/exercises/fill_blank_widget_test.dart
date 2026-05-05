import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tangent/data/models/exercise.dart';
import 'package:tangent/features/lesson/exercises/fill_blank_widget.dart';

import '../../../helpers/theme_wrap.dart';

ExerciseFillBlank _ex() => ExerciseFillBlank(
      id: 'fb1',
      topicId: 't1',
      templateMd: 'import {{1}} as {{2}}',
      blanks: const <FillBlank>[
        FillBlank(index: 1, accepts: <String>['pandas']),
        FillBlank(index: 2, accepts: <String>['pd']),
      ],
      explanationMd: 'Standard pandas import alias.',
    );

void main() {
  testWidgets('renders one TextField per blank', (WidgetTester tester) async {
    await tester.pumpWidget(wrap(FillBlankWidget(
      exercise: _ex(),
      values: const <String>['', ''],
      graded: false,
      perBlankCorrect: const <bool>[],
      onChanged: (_) {},
    )));
    expect(find.byType(TextField), findsNWidgets(2));
  });

  testWidgets('typing fires onChanged with merged blank list',
      (WidgetTester tester) async {
    List<String> got = const <String>[];
    await tester.pumpWidget(wrap(FillBlankWidget(
      exercise: _ex(),
      values: const <String>['', ''],
      graded: false,
      perBlankCorrect: const <bool>[],
      onChanged: (List<String> v) => got = v,
    )));

    final Finder fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'pandas');
    expect(got, equals(<String>['pandas', '']));
    await tester.enterText(fields.at(1), 'pd');
    expect(got, equals(<String>['pandas', 'pd']));
  });

  testWidgets('graded=true disables the fields', (WidgetTester tester) async {
    await tester.pumpWidget(wrap(FillBlankWidget(
      exercise: _ex(),
      values: const <String>['pandas', 'pd'],
      graded: true,
      perBlankCorrect: const <bool>[true, true],
      onChanged: (_) {},
    )));
    final TextField first = tester.widget<TextField>(find.byType(TextField).first);
    expect(first.enabled, isFalse);
  });
}
