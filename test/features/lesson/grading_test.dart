import 'package:flutter_test/flutter_test.dart';
import 'package:tangent/data/models/exercise.dart';
import 'package:tangent/features/lesson/grading.dart';

void main() {
  group('grade — MCQ', () {
    final ExerciseMcq single = const Exercise.mcq(
      id: 'x',
      topicId: 't',
      promptMd: 'Q?',
      options: <String>['a', 'b', 'c'],
      correctIndices: <int>[1],
      explanationMd: '',
    ) as ExerciseMcq;

    test('single-select correct', () {
      expect(grade(single, <int>[1]).correct, isTrue);
    });
    test('single-select wrong', () {
      expect(grade(single, <int>[0]).correct, isFalse);
    });
    test('no answer is wrong', () {
      expect(grade(single, <int>[]).correct, isFalse);
      expect(grade(single, null).correct, isFalse);
    });

    final ExerciseMcq multi = const Exercise.mcq(
      id: 'x',
      topicId: 't',
      promptMd: 'Q?',
      options: <String>['a', 'b', 'c', 'd'],
      correctIndices: <int>[0, 2],
      explanationMd: '',
    ) as ExerciseMcq;

    test('multi-select all correct (any order)', () {
      expect(grade(multi, <int>[2, 0]).correct, isTrue);
    });
    test('multi-select missing one is wrong', () {
      expect(grade(multi, <int>[0]).correct, isFalse);
    });
    test('multi-select with extra is wrong', () {
      expect(grade(multi, <int>[0, 1, 2]).correct, isFalse);
    });
  });

  group('grade — FillBlank', () {
    final ExerciseFillBlank ex = const Exercise.fillBlank(
      id: 'x',
      topicId: 't',
      templateMd: 'pd.{{1}} and pd.{{2}}',
      blanks: <FillBlank>[
        FillBlank(index: 1, accepts: <String>['Series'], caseSensitive: true),
        FillBlank(index: 2, accepts: <String>['DataFrame'], caseSensitive: true),
      ],
      explanationMd: '',
    ) as ExerciseFillBlank;

    test('all blanks correct', () {
      final GradingResult r =
          grade(ex, <String>['Series', 'DataFrame']);
      expect(r.correct, isTrue);
      expect(r.perBlankCorrect, <bool>[true, true]);
    });
    test('partial — one wrong → overall wrong', () {
      final GradingResult r = grade(ex, <String>['Series', 'dataframe']);
      expect(r.correct, isFalse);
      expect(r.perBlankCorrect, <bool>[true, false]);
    });
    test('case-insensitive blank tolerates case', () {
      final ExerciseFillBlank ci = const Exercise.fillBlank(
        id: 'y',
        topicId: 't',
        templateMd: '{{1}}',
        blanks: <FillBlank>[
          FillBlank(index: 1, accepts: <String>['>='], caseSensitive: false),
        ],
        explanationMd: '',
      ) as ExerciseFillBlank;
      expect(grade(ci, <String>['>=']).correct, isTrue);
      expect(grade(ci, <String>[' >= ']).correct, isTrue);
    });
  });

  group('grade — TypeLine', () {
    final ExerciseTypeLine ex = const Exercise.typeLine(
      id: 'x',
      topicId: 't',
      promptMd: 'p',
      expected: 'import pandas as pd',
      normalizers: <String>['whitespace', 'quote_style'],
      explanationMd: '',
    ) as ExerciseTypeLine;

    test('exact match', () {
      expect(grade(ex, 'import pandas as pd').correct, isTrue);
    });
    test('extra whitespace normalized away', () {
      expect(grade(ex, '  import   pandas  as pd ').correct, isTrue);
    });
    test('quote variants accepted', () {
      final ExerciseTypeLine quoted = const Exercise.typeLine(
        id: 'q',
        topicId: 't',
        promptMd: 'p',
        expected: "df = pd.read_csv('eval.csv')",
        normalizers: <String>['whitespace', 'quote_style'],
        explanationMd: '',
      ) as ExerciseTypeLine;
      expect(grade(quoted, 'df = pd.read_csv("eval.csv")').correct, isTrue);
    });
    test('typo → wrong', () {
      expect(grade(ex, 'import panda as pd').correct, isFalse);
    });
  });

  group('grade — Numeric', () {
    final ExerciseNumeric ex = const Exercise.numeric(
      id: 'x',
      topicId: 't',
      promptMd: 'p',
      expected: 0.39,
      tolerance: 0.005,
      explanationMd: '',
    ) as ExerciseNumeric;

    test('exact match', () {
      expect(grade(ex, 0.39).correct, isTrue);
    });
    test('within tolerance', () {
      expect(grade(ex, 0.388).correct, isTrue);
      expect(grade(ex, 0.394).correct, isTrue);
    });
    test('outside tolerance', () {
      expect(grade(ex, 0.42).correct, isFalse);
    });
    test('string parses to number', () {
      expect(grade(ex, '0.39').correct, isTrue);
      expect(grade(ex, ' 0.39 ').correct, isTrue);
    });
    test('non-numeric is wrong', () {
      expect(grade(ex, 'pi').correct, isFalse);
      expect(grade(ex, '').correct, isFalse);
      expect(grade(ex, null).correct, isFalse);
    });
    test('zero tolerance (integer answer)', () {
      final ExerciseNumeric strict = const Exercise.numeric(
        id: 'y',
        topicId: 't',
        promptMd: 'p',
        expected: 240,
        tolerance: 0,
        explanationMd: '',
      ) as ExerciseNumeric;
      expect(grade(strict, 240).correct, isTrue);
      expect(grade(strict, 241).correct, isFalse);
    });
  });
}
