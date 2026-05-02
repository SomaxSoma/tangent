import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../db/database.dart';
import '../models/domain.dart';
import '../models/exercise.dart';
import '../models/module.dart';
import '../models/topic.dart';
import '../models/walkthrough_block.dart';

part 'content_repository.g.dart';

/// Read-only access to the seeded content. Inflates Drift rows back into
/// freezed models, deserializing JSON sub-documents (walkthrough blocks,
/// exercise payloads) along the way.
class ContentRepository {
  ContentRepository(this._db);
  final AppDatabase _db;

  Future<List<Domain>> domains() async {
    final List<DomainRow> rows = await (_db.select(_db.domains)
          ..orderBy(<OrderClauseGenerator<$DomainsTable>>[
            (d) => OrderingTerm.asc(d.sortOrder),
          ]))
        .get();
    return rows.map(_toDomain).toList();
  }

  Future<Domain?> domainBySlug(String slug) async {
    final DomainRow? row = await (_db.select(_db.domains)
          ..where(($DomainsTable d) => d.slug.equals(slug)))
        .getSingleOrNull();
    return row == null ? null : _toDomain(row);
  }

  Future<List<Module>> modulesByDomain(String domainId) async {
    final List<ModuleRow> rows = await (_db.select(_db.modules)
          ..where(($ModulesTable m) => m.domainId.equals(domainId))
          ..orderBy(<OrderClauseGenerator<$ModulesTable>>[
            (m) => OrderingTerm.asc(m.sortOrder),
          ]))
        .get();
    final List<Module> result = <Module>[];
    for (final ModuleRow row in rows) {
      final List<Topic> topics = await topicsByModule(row.id);
      result.add(_toModule(row, topics));
    }
    return result;
  }

  Future<List<Topic>> topicsByModule(String moduleId) async {
    final List<TopicRow> rows = await (_db.select(_db.topics)
          ..where(($TopicsTable t) => t.moduleId.equals(moduleId))
          ..orderBy(<OrderClauseGenerator<$TopicsTable>>[
            (t) => OrderingTerm.asc(t.sortOrder),
          ]))
        .get();
    final List<Topic> result = <Topic>[];
    for (final TopicRow row in rows) {
      final List<Exercise> exercises = await exercisesByTopic(row.id);
      result.add(_toTopic(row, exercises));
    }
    return result;
  }

  Future<Topic?> topicById(String id) async {
    final TopicRow? row = await (_db.select(_db.topics)
          ..where(($TopicsTable t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    final List<Exercise> exercises = await exercisesByTopic(id);
    return _toTopic(row, exercises);
  }

  Future<List<Exercise>> exercisesByTopic(String topicId) async {
    final List<ExerciseRow> rows = await (_db.select(_db.exercises)
          ..where(($ExercisesTable e) => e.topicId.equals(topicId))
          ..orderBy(<OrderClauseGenerator<$ExercisesTable>>[
            (e) => OrderingTerm.asc(e.sortOrder),
          ]))
        .get();
    return rows.map(_toExercise).toList();
  }

  /// Returns the next topic in the same module, or null if [afterTopicId]
  /// is the last one. Doesn't cross module boundaries — that's the path
  /// screen's job.
  Future<Topic?> nextTopic(String afterTopicId) async {
    final TopicRow? current = await (_db.select(_db.topics)
          ..where(($TopicsTable t) => t.id.equals(afterTopicId)))
        .getSingleOrNull();
    if (current == null) return null;
    final TopicRow? next = await (_db.select(_db.topics)
          ..where(($TopicsTable t) =>
              t.moduleId.equals(current.moduleId) &
              t.sortOrder.isBiggerThanValue(current.sortOrder))
          ..orderBy(<OrderClauseGenerator<$TopicsTable>>[
            (t) => OrderingTerm.asc(t.sortOrder),
          ])
          ..limit(1))
        .getSingleOrNull();
    if (next == null) return null;
    return _toTopic(next, await exercisesByTopic(next.id));
  }

  // ─── row → model ──────────────────────────────────────────────────────

  Domain _toDomain(DomainRow r) => Domain(
        id: r.id,
        slug: r.slug,
        name: r.name,
        blurb: r.blurb,
        accentColor: r.accentColor,
        iconKey: r.iconKey,
        sortOrder: r.sortOrder,
      );

  Module _toModule(ModuleRow r, List<Topic> topics) => Module(
        id: r.id,
        domainId: r.domainId,
        sortOrder: r.sortOrder,
        title: r.title,
        blurb: r.blurb,
        prerequisiteIds: (jsonDecode(r.prerequisiteIdsJson) as List<dynamic>)
            .cast<String>(),
        topics: topics,
      );

  Topic _toTopic(TopicRow r, List<Exercise> exercises) {
    final List<WalkthroughBlock> blocks =
        (jsonDecode(r.walkthroughBlocksJson) as List<dynamic>)
            .map((Object? j) =>
                WalkthroughBlock.fromJson(j! as Map<String, dynamic>))
            .toList();
    return Topic(
      id: r.id,
      moduleId: r.moduleId,
      sortOrder: r.sortOrder,
      title: r.title,
      conceptMarkdown: r.conceptMd,
      useCaseMarkdown: r.useCaseMd,
      walkthroughBlocks: blocks,
      exercises: exercises,
      estMinutes: r.estMinutes,
      tags: (jsonDecode(r.tagsJson) as List<dynamic>).cast<String>(),
    );
  }

  Exercise _toExercise(ExerciseRow r) => Exercise.fromJson(
        jsonDecode(r.payloadJson) as Map<String, dynamic>,
      );
}

@Riverpod(keepAlive: true)
ContentRepository contentRepository(Ref ref) =>
    ContentRepository(ref.watch(appDatabaseProvider));
