import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tangent/data/models/content_bundle.dart';

void main() {
  group('seed JSON bundles', () {
    final List<File> bundleFiles = Directory('assets/content')
        .listSync(recursive: true)
        .whereType<File>()
        .where((File f) => f.path.endsWith('.json'))
        .toList();

    test('at least one seed bundle exists', () {
      expect(bundleFiles, isNotEmpty,
          reason: 'no .json under assets/content/');
    });

    for (final File file in bundleFiles) {
      final String name = file.uri.pathSegments.last;

      test('$name — parses and meets quality bar', () {
        final String raw = file.readAsStringSync();
        final dynamic decoded = jsonDecode(raw);
        expect(decoded, isA<Map<String, dynamic>>());

        final ContentBundle bundle =
            ContentBundle.fromJson(decoded as Map<String, dynamic>);

        // Domain non-empty.
        expect(bundle.domain.id, isNotEmpty);
        expect(bundle.domain.slug, isNotEmpty);
        expect(bundle.domain.name, isNotEmpty);
        expect(bundle.modules, isNotEmpty);

        for (final m in bundle.modules) {
          expect(m.id, isNotEmpty);
          expect(m.title, isNotEmpty);
          expect(m.topics, isNotEmpty,
              reason: 'module ${m.id} has no topics');

          for (final t in m.topics) {
            expect(t.id, isNotEmpty);
            expect(t.title, isNotEmpty);
            expect(t.conceptMarkdown, isNotEmpty,
                reason: 'topic ${t.id} missing concept');
            expect(t.useCaseMarkdown, isNotEmpty,
                reason: 'topic ${t.id} missing use-case');
            expect(t.walkthroughBlocks, isNotEmpty,
                reason: 'topic ${t.id} has no walkthrough blocks');

            // Hard requirement: every topic ships >=10 exercises.
            expect(t.exercises.length, greaterThanOrEqualTo(10),
                reason:
                    'topic ${t.id} has ${t.exercises.length} exercises; <10');

            // At least one exercise tagged ai_safety.
            final bool hasSafetyTag = t.exercises.any(
              (ex) => (ex.toJson()['tags'] as List<dynamic>? ?? const [])
                  .cast<String>()
                  .contains('ai_safety'),
            );
            expect(hasSafetyTag, isTrue,
                reason: 'topic ${t.id} has no ai_safety-tagged exercise');
          }
        }
      });
    }

    test('round-trip — fromJson(toJson(b)) == b for every bundle', () {
      for (final File file in bundleFiles) {
        final String raw = file.readAsStringSync();
        final ContentBundle a = ContentBundle.fromJson(
            jsonDecode(raw) as Map<String, dynamic>);
        final ContentBundle b = ContentBundle.fromJson(a.toJson());
        expect(b, equals(a),
            reason: 'round-trip mismatch on ${file.uri.pathSegments.last}');
      }
    });
  });
}
