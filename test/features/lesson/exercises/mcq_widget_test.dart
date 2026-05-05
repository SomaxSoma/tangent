import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tangent/data/models/exercise.dart';
import 'package:tangent/features/lesson/exercises/mcq_widget.dart';

import '../../../helpers/theme_wrap.dart';

ExerciseMcq _ex({List<int> correctIndices = const <int>[1]}) =>
    ExerciseMcq(
      id: 'ex1',
      topicId: 't1',
      promptMd: 'What is the question?',
      options: const <String>['Option A', 'Option B', 'Option C'],
      correctIndices: correctIndices,
      explanationMd: 'Because.',
    );

void main() {
  group('McqWidget — pre-grade', () {
    testWidgets('tapping an option fires onChanged with [index]',
        (WidgetTester tester) async {
      List<int> got = const <int>[];
      await tester.pumpWidget(wrap(McqWidget(
        exercise: _ex(),
        selected: const <int>[],
        graded: false,
        onChanged: (List<int> v) => got = v,
      )));

      await tester.tap(find.text('Option A'));
      await tester.pump();
      expect(got, equals(<int>[0]));
    });

    testWidgets('multi-select accumulates picks', (WidgetTester tester) async {
      List<int> got = const <int>[];
      await tester.pumpWidget(wrap(McqWidget(
        exercise: _ex(correctIndices: const <int>[0, 2]),
        selected: const <int>[],
        graded: false,
        onChanged: (List<int> v) => got = v,
      )));

      // Tapping toggles relative to the *passed* selected list — for the
      // first tap the list is empty so we add 0.
      await tester.tap(find.text('Option A'));
      await tester.pump();
      expect(got, equals(<int>[0]));
    });

    testWidgets('graded=false hides correctness icons',
        (WidgetTester tester) async {
      await tester.pumpWidget(wrap(McqWidget(
        exercise: _ex(),
        selected: const <int>[1],
        graded: false,
        onChanged: (_) {},
      )));
      expect(find.byIcon(Icons.check_rounded), findsNothing);
      expect(find.byIcon(Icons.close_rounded), findsNothing);
    });
  });

  group('McqWidget — graded', () {
    testWidgets('correct pick shows check', (WidgetTester tester) async {
      await tester.pumpWidget(wrap(McqWidget(
        exercise: _ex(correctIndices: const <int>[1]),
        selected: const <int>[1],
        graded: true,
        onChanged: (_) {},
      )));
      // The picked-and-correct chip renders a check icon.
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    });

    testWidgets('wrong pick shows X plus a missed-correct check',
        (WidgetTester tester) async {
      await tester.pumpWidget(wrap(McqWidget(
        exercise: _ex(correctIndices: const <int>[1]),
        selected: const <int>[0],
        graded: true,
        onChanged: (_) {},
      )));
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    });

    testWidgets('graded suppresses further taps (onTap is null)',
        (WidgetTester tester) async {
      bool tapped = false;
      await tester.pumpWidget(wrap(McqWidget(
        exercise: _ex(),
        selected: const <int>[1],
        graded: true,
        onChanged: (_) => tapped = true,
      )));
      await tester.tap(find.text('Option A'));
      await tester.pump();
      expect(tapped, isFalse);
    });
  });
}
