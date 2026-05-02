import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../db/database.dart';
import '../models/content_bundle.dart';

part 'content_loader.g.dart';

/// Reads every `assets/content/**.json` file bundled with the app and
/// upserts its rows into Drift. Idempotent — safe to call on every launch
/// (downstream we still gate on [UserProfile.seededAt] to avoid re-running).
class ContentLoader {
  ContentLoader(this._db);
  final AppDatabase _db;

  /// True iff at least one domain row exists.
  Future<bool> isSeeded() async {
    final List<DomainRow> rows =
        await (_db.select(_db.domains)..limit(1)).get();
    return rows.isNotEmpty;
  }

  /// Loads every bundled content JSON, decodes it, and writes rows into the
  /// database. Returns the total number of topics seen.
  Future<int> seed() async {
    final AssetManifest manifest =
        await AssetManifest.loadFromAssetBundle(rootBundle);
    final List<String> paths = manifest
        .listAssets()
        .where((String p) =>
            p.startsWith('assets/content/') && p.endsWith('.json'))
        .toList()
      ..sort();

    int topicCount = 0;
    await _db.transaction(() async {
      for (final String path in paths) {
        final String raw = await rootBundle.loadString(path);
        final Object? decoded = jsonDecode(raw);
        if (decoded is! Map<String, dynamic>) continue;
        final ContentBundle bundle = ContentBundle.fromJson(decoded);
        topicCount += await _writeBundle(bundle);
      }
    });
    return topicCount;
  }

  Future<int> _writeBundle(ContentBundle bundle) async {
    await _db.into(_db.domains).insertOnConflictUpdate(
          DomainsCompanion.insert(
            id: bundle.domain.id,
            slug: bundle.domain.slug,
            name: bundle.domain.name,
            blurb: bundle.domain.blurb,
            accentColor: bundle.domain.accentColor,
            iconKey: bundle.domain.iconKey,
            sortOrder: Value<int>(bundle.domain.sortOrder),
          ),
        );

    int topicCount = 0;
    for (final m in bundle.modules) {
      await _db.into(_db.modules).insertOnConflictUpdate(
            ModulesCompanion.insert(
              id: m.id,
              domainId: m.domainId,
              sortOrder: m.sortOrder,
              title: m.title,
              blurb: m.blurb,
              prerequisiteIdsJson:
                  Value<String>(jsonEncode(m.prerequisiteIds)),
            ),
          );

      for (final t in m.topics) {
        await _db.into(_db.topics).insertOnConflictUpdate(
              TopicsCompanion.insert(
                id: t.id,
                moduleId: t.moduleId,
                sortOrder: t.sortOrder,
                title: t.title,
                conceptMd: t.conceptMarkdown,
                useCaseMd: t.useCaseMarkdown,
                walkthroughBlocksJson: jsonEncode(
                  t.walkthroughBlocks
                      .map((b) => b.toJson())
                      .toList(growable: false),
                ),
                estMinutes: Value<int>(t.estMinutes),
                tagsJson: Value<String>(jsonEncode(t.tags)),
              ),
            );

        int sortOrder = 0;
        for (final ex in t.exercises) {
          final Map<String, dynamic> exJson = ex.toJson();
          await _db.into(_db.exercises).insertOnConflictUpdate(
                ExercisesCompanion.insert(
                  id: exJson['id'] as String,
                  topicId: t.id,
                  kind: exJson['type'] as String,
                  payloadJson: jsonEncode(exJson),
                  difficulty: Value<int>(
                    (exJson['difficulty'] as num?)?.toInt() ?? 2,
                  ),
                  tagsJson: Value<String>(
                    jsonEncode(
                      (exJson['tags'] as List<dynamic>?)
                              ?.cast<String>()
                              .toList(growable: false) ??
                          const <String>[],
                    ),
                  ),
                  sortOrder: Value<int>(sortOrder++),
                ),
              );
        }
        topicCount++;
      }
    }
    return topicCount;
  }
}

@Riverpod(keepAlive: true)
ContentLoader contentLoader(Ref ref) =>
    ContentLoader(ref.watch(appDatabaseProvider));
