// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $DomainsTable extends Domains with TableInfo<$DomainsTable, DomainRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DomainsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blurbMeta = const VerificationMeta('blurb');
  @override
  late final GeneratedColumn<String> blurb = GeneratedColumn<String>(
    'blurb',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accentColorMeta = const VerificationMeta(
    'accentColor',
  );
  @override
  late final GeneratedColumn<String> accentColor = GeneratedColumn<String>(
    'accent_color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconKeyMeta = const VerificationMeta(
    'iconKey',
  );
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
    'icon_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    name,
    blurb,
    accentColor,
    iconKey,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'domains';
  @override
  VerificationContext validateIntegrity(
    Insertable<DomainRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('blurb')) {
      context.handle(
        _blurbMeta,
        blurb.isAcceptableOrUnknown(data['blurb']!, _blurbMeta),
      );
    } else if (isInserting) {
      context.missing(_blurbMeta);
    }
    if (data.containsKey('accent_color')) {
      context.handle(
        _accentColorMeta,
        accentColor.isAcceptableOrUnknown(
          data['accent_color']!,
          _accentColorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accentColorMeta);
    }
    if (data.containsKey('icon_key')) {
      context.handle(
        _iconKeyMeta,
        iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_iconKeyMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DomainRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DomainRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      blurb: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blurb'],
      )!,
      accentColor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}accent_color'],
      )!,
      iconKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_key'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $DomainsTable createAlias(String alias) {
    return $DomainsTable(attachedDatabase, alias);
  }
}

class DomainRow extends DataClass implements Insertable<DomainRow> {
  final String id;
  final String slug;
  final String name;
  final String blurb;
  final String accentColor;
  final String iconKey;
  final int sortOrder;
  const DomainRow({
    required this.id,
    required this.slug,
    required this.name,
    required this.blurb,
    required this.accentColor,
    required this.iconKey,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    map['blurb'] = Variable<String>(blurb);
    map['accent_color'] = Variable<String>(accentColor);
    map['icon_key'] = Variable<String>(iconKey);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  DomainsCompanion toCompanion(bool nullToAbsent) {
    return DomainsCompanion(
      id: Value(id),
      slug: Value(slug),
      name: Value(name),
      blurb: Value(blurb),
      accentColor: Value(accentColor),
      iconKey: Value(iconKey),
      sortOrder: Value(sortOrder),
    );
  }

  factory DomainRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DomainRow(
      id: serializer.fromJson<String>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      blurb: serializer.fromJson<String>(json['blurb']),
      accentColor: serializer.fromJson<String>(json['accentColor']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'blurb': serializer.toJson<String>(blurb),
      'accentColor': serializer.toJson<String>(accentColor),
      'iconKey': serializer.toJson<String>(iconKey),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  DomainRow copyWith({
    String? id,
    String? slug,
    String? name,
    String? blurb,
    String? accentColor,
    String? iconKey,
    int? sortOrder,
  }) => DomainRow(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    name: name ?? this.name,
    blurb: blurb ?? this.blurb,
    accentColor: accentColor ?? this.accentColor,
    iconKey: iconKey ?? this.iconKey,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  DomainRow copyWithCompanion(DomainsCompanion data) {
    return DomainRow(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      blurb: data.blurb.present ? data.blurb.value : this.blurb,
      accentColor: data.accentColor.present
          ? data.accentColor.value
          : this.accentColor,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DomainRow(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('blurb: $blurb, ')
          ..write('accentColor: $accentColor, ')
          ..write('iconKey: $iconKey, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, slug, name, blurb, accentColor, iconKey, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DomainRow &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.blurb == this.blurb &&
          other.accentColor == this.accentColor &&
          other.iconKey == this.iconKey &&
          other.sortOrder == this.sortOrder);
}

class DomainsCompanion extends UpdateCompanion<DomainRow> {
  final Value<String> id;
  final Value<String> slug;
  final Value<String> name;
  final Value<String> blurb;
  final Value<String> accentColor;
  final Value<String> iconKey;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const DomainsCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.blurb = const Value.absent(),
    this.accentColor = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DomainsCompanion.insert({
    required String id,
    required String slug,
    required String name,
    required String blurb,
    required String accentColor,
    required String iconKey,
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       slug = Value(slug),
       name = Value(name),
       blurb = Value(blurb),
       accentColor = Value(accentColor),
       iconKey = Value(iconKey);
  static Insertable<DomainRow> custom({
    Expression<String>? id,
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? blurb,
    Expression<String>? accentColor,
    Expression<String>? iconKey,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (blurb != null) 'blurb': blurb,
      if (accentColor != null) 'accent_color': accentColor,
      if (iconKey != null) 'icon_key': iconKey,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DomainsCompanion copyWith({
    Value<String>? id,
    Value<String>? slug,
    Value<String>? name,
    Value<String>? blurb,
    Value<String>? accentColor,
    Value<String>? iconKey,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return DomainsCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      blurb: blurb ?? this.blurb,
      accentColor: accentColor ?? this.accentColor,
      iconKey: iconKey ?? this.iconKey,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (blurb.present) {
      map['blurb'] = Variable<String>(blurb.value);
    }
    if (accentColor.present) {
      map['accent_color'] = Variable<String>(accentColor.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DomainsCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('blurb: $blurb, ')
          ..write('accentColor: $accentColor, ')
          ..write('iconKey: $iconKey, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ModulesTable extends Modules with TableInfo<$ModulesTable, ModuleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _domainIdMeta = const VerificationMeta(
    'domainId',
  );
  @override
  late final GeneratedColumn<String> domainId = GeneratedColumn<String>(
    'domain_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES domains (id)',
    ),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blurbMeta = const VerificationMeta('blurb');
  @override
  late final GeneratedColumn<String> blurb = GeneratedColumn<String>(
    'blurb',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _prerequisiteIdsJsonMeta =
      const VerificationMeta('prerequisiteIdsJson');
  @override
  late final GeneratedColumn<String> prerequisiteIdsJson =
      GeneratedColumn<String>(
        'prerequisite_ids_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    domainId,
    sortOrder,
    title,
    blurb,
    prerequisiteIdsJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'modules';
  @override
  VerificationContext validateIntegrity(
    Insertable<ModuleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('domain_id')) {
      context.handle(
        _domainIdMeta,
        domainId.isAcceptableOrUnknown(data['domain_id']!, _domainIdMeta),
      );
    } else if (isInserting) {
      context.missing(_domainIdMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('blurb')) {
      context.handle(
        _blurbMeta,
        blurb.isAcceptableOrUnknown(data['blurb']!, _blurbMeta),
      );
    } else if (isInserting) {
      context.missing(_blurbMeta);
    }
    if (data.containsKey('prerequisite_ids_json')) {
      context.handle(
        _prerequisiteIdsJsonMeta,
        prerequisiteIdsJson.isAcceptableOrUnknown(
          data['prerequisite_ids_json']!,
          _prerequisiteIdsJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ModuleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ModuleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      domainId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}domain_id'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      blurb: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blurb'],
      )!,
      prerequisiteIdsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prerequisite_ids_json'],
      )!,
    );
  }

  @override
  $ModulesTable createAlias(String alias) {
    return $ModulesTable(attachedDatabase, alias);
  }
}

class ModuleRow extends DataClass implements Insertable<ModuleRow> {
  final String id;
  final String domainId;
  final int sortOrder;
  final String title;
  final String blurb;
  final String prerequisiteIdsJson;
  const ModuleRow({
    required this.id,
    required this.domainId,
    required this.sortOrder,
    required this.title,
    required this.blurb,
    required this.prerequisiteIdsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['domain_id'] = Variable<String>(domainId);
    map['sort_order'] = Variable<int>(sortOrder);
    map['title'] = Variable<String>(title);
    map['blurb'] = Variable<String>(blurb);
    map['prerequisite_ids_json'] = Variable<String>(prerequisiteIdsJson);
    return map;
  }

  ModulesCompanion toCompanion(bool nullToAbsent) {
    return ModulesCompanion(
      id: Value(id),
      domainId: Value(domainId),
      sortOrder: Value(sortOrder),
      title: Value(title),
      blurb: Value(blurb),
      prerequisiteIdsJson: Value(prerequisiteIdsJson),
    );
  }

  factory ModuleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ModuleRow(
      id: serializer.fromJson<String>(json['id']),
      domainId: serializer.fromJson<String>(json['domainId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      title: serializer.fromJson<String>(json['title']),
      blurb: serializer.fromJson<String>(json['blurb']),
      prerequisiteIdsJson: serializer.fromJson<String>(
        json['prerequisiteIdsJson'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'domainId': serializer.toJson<String>(domainId),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'title': serializer.toJson<String>(title),
      'blurb': serializer.toJson<String>(blurb),
      'prerequisiteIdsJson': serializer.toJson<String>(prerequisiteIdsJson),
    };
  }

  ModuleRow copyWith({
    String? id,
    String? domainId,
    int? sortOrder,
    String? title,
    String? blurb,
    String? prerequisiteIdsJson,
  }) => ModuleRow(
    id: id ?? this.id,
    domainId: domainId ?? this.domainId,
    sortOrder: sortOrder ?? this.sortOrder,
    title: title ?? this.title,
    blurb: blurb ?? this.blurb,
    prerequisiteIdsJson: prerequisiteIdsJson ?? this.prerequisiteIdsJson,
  );
  ModuleRow copyWithCompanion(ModulesCompanion data) {
    return ModuleRow(
      id: data.id.present ? data.id.value : this.id,
      domainId: data.domainId.present ? data.domainId.value : this.domainId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      title: data.title.present ? data.title.value : this.title,
      blurb: data.blurb.present ? data.blurb.value : this.blurb,
      prerequisiteIdsJson: data.prerequisiteIdsJson.present
          ? data.prerequisiteIdsJson.value
          : this.prerequisiteIdsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ModuleRow(')
          ..write('id: $id, ')
          ..write('domainId: $domainId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('title: $title, ')
          ..write('blurb: $blurb, ')
          ..write('prerequisiteIdsJson: $prerequisiteIdsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, domainId, sortOrder, title, blurb, prerequisiteIdsJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ModuleRow &&
          other.id == this.id &&
          other.domainId == this.domainId &&
          other.sortOrder == this.sortOrder &&
          other.title == this.title &&
          other.blurb == this.blurb &&
          other.prerequisiteIdsJson == this.prerequisiteIdsJson);
}

class ModulesCompanion extends UpdateCompanion<ModuleRow> {
  final Value<String> id;
  final Value<String> domainId;
  final Value<int> sortOrder;
  final Value<String> title;
  final Value<String> blurb;
  final Value<String> prerequisiteIdsJson;
  final Value<int> rowid;
  const ModulesCompanion({
    this.id = const Value.absent(),
    this.domainId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.title = const Value.absent(),
    this.blurb = const Value.absent(),
    this.prerequisiteIdsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ModulesCompanion.insert({
    required String id,
    required String domainId,
    required int sortOrder,
    required String title,
    required String blurb,
    this.prerequisiteIdsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       domainId = Value(domainId),
       sortOrder = Value(sortOrder),
       title = Value(title),
       blurb = Value(blurb);
  static Insertable<ModuleRow> custom({
    Expression<String>? id,
    Expression<String>? domainId,
    Expression<int>? sortOrder,
    Expression<String>? title,
    Expression<String>? blurb,
    Expression<String>? prerequisiteIdsJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (domainId != null) 'domain_id': domainId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (title != null) 'title': title,
      if (blurb != null) 'blurb': blurb,
      if (prerequisiteIdsJson != null)
        'prerequisite_ids_json': prerequisiteIdsJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ModulesCompanion copyWith({
    Value<String>? id,
    Value<String>? domainId,
    Value<int>? sortOrder,
    Value<String>? title,
    Value<String>? blurb,
    Value<String>? prerequisiteIdsJson,
    Value<int>? rowid,
  }) {
    return ModulesCompanion(
      id: id ?? this.id,
      domainId: domainId ?? this.domainId,
      sortOrder: sortOrder ?? this.sortOrder,
      title: title ?? this.title,
      blurb: blurb ?? this.blurb,
      prerequisiteIdsJson: prerequisiteIdsJson ?? this.prerequisiteIdsJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (domainId.present) {
      map['domain_id'] = Variable<String>(domainId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (blurb.present) {
      map['blurb'] = Variable<String>(blurb.value);
    }
    if (prerequisiteIdsJson.present) {
      map['prerequisite_ids_json'] = Variable<String>(
        prerequisiteIdsJson.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModulesCompanion(')
          ..write('id: $id, ')
          ..write('domainId: $domainId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('title: $title, ')
          ..write('blurb: $blurb, ')
          ..write('prerequisiteIdsJson: $prerequisiteIdsJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TopicsTable extends Topics with TableInfo<$TopicsTable, TopicRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TopicsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moduleIdMeta = const VerificationMeta(
    'moduleId',
  );
  @override
  late final GeneratedColumn<String> moduleId = GeneratedColumn<String>(
    'module_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES modules (id)',
    ),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conceptMdMeta = const VerificationMeta(
    'conceptMd',
  );
  @override
  late final GeneratedColumn<String> conceptMd = GeneratedColumn<String>(
    'concept_md',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _useCaseMdMeta = const VerificationMeta(
    'useCaseMd',
  );
  @override
  late final GeneratedColumn<String> useCaseMd = GeneratedColumn<String>(
    'use_case_md',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _walkthroughBlocksJsonMeta =
      const VerificationMeta('walkthroughBlocksJson');
  @override
  late final GeneratedColumn<String> walkthroughBlocksJson =
      GeneratedColumn<String>(
        'walkthrough_blocks_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _estMinutesMeta = const VerificationMeta(
    'estMinutes',
  );
  @override
  late final GeneratedColumn<int> estMinutes = GeneratedColumn<int>(
    'est_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    moduleId,
    sortOrder,
    title,
    conceptMd,
    useCaseMd,
    walkthroughBlocksJson,
    estMinutes,
    tagsJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'topics';
  @override
  VerificationContext validateIntegrity(
    Insertable<TopicRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('module_id')) {
      context.handle(
        _moduleIdMeta,
        moduleId.isAcceptableOrUnknown(data['module_id']!, _moduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleIdMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('concept_md')) {
      context.handle(
        _conceptMdMeta,
        conceptMd.isAcceptableOrUnknown(data['concept_md']!, _conceptMdMeta),
      );
    } else if (isInserting) {
      context.missing(_conceptMdMeta);
    }
    if (data.containsKey('use_case_md')) {
      context.handle(
        _useCaseMdMeta,
        useCaseMd.isAcceptableOrUnknown(data['use_case_md']!, _useCaseMdMeta),
      );
    } else if (isInserting) {
      context.missing(_useCaseMdMeta);
    }
    if (data.containsKey('walkthrough_blocks_json')) {
      context.handle(
        _walkthroughBlocksJsonMeta,
        walkthroughBlocksJson.isAcceptableOrUnknown(
          data['walkthrough_blocks_json']!,
          _walkthroughBlocksJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_walkthroughBlocksJsonMeta);
    }
    if (data.containsKey('est_minutes')) {
      context.handle(
        _estMinutesMeta,
        estMinutes.isAcceptableOrUnknown(data['est_minutes']!, _estMinutesMeta),
      );
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TopicRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TopicRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      moduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_id'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      conceptMd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}concept_md'],
      )!,
      useCaseMd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}use_case_md'],
      )!,
      walkthroughBlocksJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}walkthrough_blocks_json'],
      )!,
      estMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}est_minutes'],
      )!,
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
    );
  }

  @override
  $TopicsTable createAlias(String alias) {
    return $TopicsTable(attachedDatabase, alias);
  }
}

class TopicRow extends DataClass implements Insertable<TopicRow> {
  final String id;
  final String moduleId;
  final int sortOrder;
  final String title;
  final String conceptMd;
  final String useCaseMd;
  final String walkthroughBlocksJson;
  final int estMinutes;
  final String tagsJson;
  const TopicRow({
    required this.id,
    required this.moduleId,
    required this.sortOrder,
    required this.title,
    required this.conceptMd,
    required this.useCaseMd,
    required this.walkthroughBlocksJson,
    required this.estMinutes,
    required this.tagsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['module_id'] = Variable<String>(moduleId);
    map['sort_order'] = Variable<int>(sortOrder);
    map['title'] = Variable<String>(title);
    map['concept_md'] = Variable<String>(conceptMd);
    map['use_case_md'] = Variable<String>(useCaseMd);
    map['walkthrough_blocks_json'] = Variable<String>(walkthroughBlocksJson);
    map['est_minutes'] = Variable<int>(estMinutes);
    map['tags_json'] = Variable<String>(tagsJson);
    return map;
  }

  TopicsCompanion toCompanion(bool nullToAbsent) {
    return TopicsCompanion(
      id: Value(id),
      moduleId: Value(moduleId),
      sortOrder: Value(sortOrder),
      title: Value(title),
      conceptMd: Value(conceptMd),
      useCaseMd: Value(useCaseMd),
      walkthroughBlocksJson: Value(walkthroughBlocksJson),
      estMinutes: Value(estMinutes),
      tagsJson: Value(tagsJson),
    );
  }

  factory TopicRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TopicRow(
      id: serializer.fromJson<String>(json['id']),
      moduleId: serializer.fromJson<String>(json['moduleId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      title: serializer.fromJson<String>(json['title']),
      conceptMd: serializer.fromJson<String>(json['conceptMd']),
      useCaseMd: serializer.fromJson<String>(json['useCaseMd']),
      walkthroughBlocksJson: serializer.fromJson<String>(
        json['walkthroughBlocksJson'],
      ),
      estMinutes: serializer.fromJson<int>(json['estMinutes']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'moduleId': serializer.toJson<String>(moduleId),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'title': serializer.toJson<String>(title),
      'conceptMd': serializer.toJson<String>(conceptMd),
      'useCaseMd': serializer.toJson<String>(useCaseMd),
      'walkthroughBlocksJson': serializer.toJson<String>(walkthroughBlocksJson),
      'estMinutes': serializer.toJson<int>(estMinutes),
      'tagsJson': serializer.toJson<String>(tagsJson),
    };
  }

  TopicRow copyWith({
    String? id,
    String? moduleId,
    int? sortOrder,
    String? title,
    String? conceptMd,
    String? useCaseMd,
    String? walkthroughBlocksJson,
    int? estMinutes,
    String? tagsJson,
  }) => TopicRow(
    id: id ?? this.id,
    moduleId: moduleId ?? this.moduleId,
    sortOrder: sortOrder ?? this.sortOrder,
    title: title ?? this.title,
    conceptMd: conceptMd ?? this.conceptMd,
    useCaseMd: useCaseMd ?? this.useCaseMd,
    walkthroughBlocksJson: walkthroughBlocksJson ?? this.walkthroughBlocksJson,
    estMinutes: estMinutes ?? this.estMinutes,
    tagsJson: tagsJson ?? this.tagsJson,
  );
  TopicRow copyWithCompanion(TopicsCompanion data) {
    return TopicRow(
      id: data.id.present ? data.id.value : this.id,
      moduleId: data.moduleId.present ? data.moduleId.value : this.moduleId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      title: data.title.present ? data.title.value : this.title,
      conceptMd: data.conceptMd.present ? data.conceptMd.value : this.conceptMd,
      useCaseMd: data.useCaseMd.present ? data.useCaseMd.value : this.useCaseMd,
      walkthroughBlocksJson: data.walkthroughBlocksJson.present
          ? data.walkthroughBlocksJson.value
          : this.walkthroughBlocksJson,
      estMinutes: data.estMinutes.present
          ? data.estMinutes.value
          : this.estMinutes,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TopicRow(')
          ..write('id: $id, ')
          ..write('moduleId: $moduleId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('title: $title, ')
          ..write('conceptMd: $conceptMd, ')
          ..write('useCaseMd: $useCaseMd, ')
          ..write('walkthroughBlocksJson: $walkthroughBlocksJson, ')
          ..write('estMinutes: $estMinutes, ')
          ..write('tagsJson: $tagsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    moduleId,
    sortOrder,
    title,
    conceptMd,
    useCaseMd,
    walkthroughBlocksJson,
    estMinutes,
    tagsJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TopicRow &&
          other.id == this.id &&
          other.moduleId == this.moduleId &&
          other.sortOrder == this.sortOrder &&
          other.title == this.title &&
          other.conceptMd == this.conceptMd &&
          other.useCaseMd == this.useCaseMd &&
          other.walkthroughBlocksJson == this.walkthroughBlocksJson &&
          other.estMinutes == this.estMinutes &&
          other.tagsJson == this.tagsJson);
}

class TopicsCompanion extends UpdateCompanion<TopicRow> {
  final Value<String> id;
  final Value<String> moduleId;
  final Value<int> sortOrder;
  final Value<String> title;
  final Value<String> conceptMd;
  final Value<String> useCaseMd;
  final Value<String> walkthroughBlocksJson;
  final Value<int> estMinutes;
  final Value<String> tagsJson;
  final Value<int> rowid;
  const TopicsCompanion({
    this.id = const Value.absent(),
    this.moduleId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.title = const Value.absent(),
    this.conceptMd = const Value.absent(),
    this.useCaseMd = const Value.absent(),
    this.walkthroughBlocksJson = const Value.absent(),
    this.estMinutes = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TopicsCompanion.insert({
    required String id,
    required String moduleId,
    required int sortOrder,
    required String title,
    required String conceptMd,
    required String useCaseMd,
    required String walkthroughBlocksJson,
    this.estMinutes = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       moduleId = Value(moduleId),
       sortOrder = Value(sortOrder),
       title = Value(title),
       conceptMd = Value(conceptMd),
       useCaseMd = Value(useCaseMd),
       walkthroughBlocksJson = Value(walkthroughBlocksJson);
  static Insertable<TopicRow> custom({
    Expression<String>? id,
    Expression<String>? moduleId,
    Expression<int>? sortOrder,
    Expression<String>? title,
    Expression<String>? conceptMd,
    Expression<String>? useCaseMd,
    Expression<String>? walkthroughBlocksJson,
    Expression<int>? estMinutes,
    Expression<String>? tagsJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (moduleId != null) 'module_id': moduleId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (title != null) 'title': title,
      if (conceptMd != null) 'concept_md': conceptMd,
      if (useCaseMd != null) 'use_case_md': useCaseMd,
      if (walkthroughBlocksJson != null)
        'walkthrough_blocks_json': walkthroughBlocksJson,
      if (estMinutes != null) 'est_minutes': estMinutes,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TopicsCompanion copyWith({
    Value<String>? id,
    Value<String>? moduleId,
    Value<int>? sortOrder,
    Value<String>? title,
    Value<String>? conceptMd,
    Value<String>? useCaseMd,
    Value<String>? walkthroughBlocksJson,
    Value<int>? estMinutes,
    Value<String>? tagsJson,
    Value<int>? rowid,
  }) {
    return TopicsCompanion(
      id: id ?? this.id,
      moduleId: moduleId ?? this.moduleId,
      sortOrder: sortOrder ?? this.sortOrder,
      title: title ?? this.title,
      conceptMd: conceptMd ?? this.conceptMd,
      useCaseMd: useCaseMd ?? this.useCaseMd,
      walkthroughBlocksJson:
          walkthroughBlocksJson ?? this.walkthroughBlocksJson,
      estMinutes: estMinutes ?? this.estMinutes,
      tagsJson: tagsJson ?? this.tagsJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (moduleId.present) {
      map['module_id'] = Variable<String>(moduleId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (conceptMd.present) {
      map['concept_md'] = Variable<String>(conceptMd.value);
    }
    if (useCaseMd.present) {
      map['use_case_md'] = Variable<String>(useCaseMd.value);
    }
    if (walkthroughBlocksJson.present) {
      map['walkthrough_blocks_json'] = Variable<String>(
        walkthroughBlocksJson.value,
      );
    }
    if (estMinutes.present) {
      map['est_minutes'] = Variable<int>(estMinutes.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TopicsCompanion(')
          ..write('id: $id, ')
          ..write('moduleId: $moduleId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('title: $title, ')
          ..write('conceptMd: $conceptMd, ')
          ..write('useCaseMd: $useCaseMd, ')
          ..write('walkthroughBlocksJson: $walkthroughBlocksJson, ')
          ..write('estMinutes: $estMinutes, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExercisesTable extends Exercises
    with TableInfo<$ExercisesTable, ExerciseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _topicIdMeta = const VerificationMeta(
    'topicId',
  );
  @override
  late final GeneratedColumn<String> topicId = GeneratedColumn<String>(
    'topic_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES topics (id)',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<int> difficulty = GeneratedColumn<int>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    topicId,
    kind,
    payloadJson,
    difficulty,
    tagsJson,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExerciseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('topic_id')) {
      context.handle(
        _topicIdMeta,
        topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta),
      );
    } else if (isInserting) {
      context.missing(_topicIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExerciseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}difficulty'],
      )!,
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $ExercisesTable createAlias(String alias) {
    return $ExercisesTable(attachedDatabase, alias);
  }
}

class ExerciseRow extends DataClass implements Insertable<ExerciseRow> {
  final String id;
  final String topicId;
  final String kind;
  final String payloadJson;
  final int difficulty;
  final String tagsJson;
  final int sortOrder;
  const ExerciseRow({
    required this.id,
    required this.topicId,
    required this.kind,
    required this.payloadJson,
    required this.difficulty,
    required this.tagsJson,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['topic_id'] = Variable<String>(topicId);
    map['kind'] = Variable<String>(kind);
    map['payload_json'] = Variable<String>(payloadJson);
    map['difficulty'] = Variable<int>(difficulty);
    map['tags_json'] = Variable<String>(tagsJson);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  ExercisesCompanion toCompanion(bool nullToAbsent) {
    return ExercisesCompanion(
      id: Value(id),
      topicId: Value(topicId),
      kind: Value(kind),
      payloadJson: Value(payloadJson),
      difficulty: Value(difficulty),
      tagsJson: Value(tagsJson),
      sortOrder: Value(sortOrder),
    );
  }

  factory ExerciseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseRow(
      id: serializer.fromJson<String>(json['id']),
      topicId: serializer.fromJson<String>(json['topicId']),
      kind: serializer.fromJson<String>(json['kind']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      difficulty: serializer.fromJson<int>(json['difficulty']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'topicId': serializer.toJson<String>(topicId),
      'kind': serializer.toJson<String>(kind),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'difficulty': serializer.toJson<int>(difficulty),
      'tagsJson': serializer.toJson<String>(tagsJson),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  ExerciseRow copyWith({
    String? id,
    String? topicId,
    String? kind,
    String? payloadJson,
    int? difficulty,
    String? tagsJson,
    int? sortOrder,
  }) => ExerciseRow(
    id: id ?? this.id,
    topicId: topicId ?? this.topicId,
    kind: kind ?? this.kind,
    payloadJson: payloadJson ?? this.payloadJson,
    difficulty: difficulty ?? this.difficulty,
    tagsJson: tagsJson ?? this.tagsJson,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  ExerciseRow copyWithCompanion(ExercisesCompanion data) {
    return ExerciseRow(
      id: data.id.present ? data.id.value : this.id,
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
      kind: data.kind.present ? data.kind.value : this.kind,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseRow(')
          ..write('id: $id, ')
          ..write('topicId: $topicId, ')
          ..write('kind: $kind, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('difficulty: $difficulty, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    topicId,
    kind,
    payloadJson,
    difficulty,
    tagsJson,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseRow &&
          other.id == this.id &&
          other.topicId == this.topicId &&
          other.kind == this.kind &&
          other.payloadJson == this.payloadJson &&
          other.difficulty == this.difficulty &&
          other.tagsJson == this.tagsJson &&
          other.sortOrder == this.sortOrder);
}

class ExercisesCompanion extends UpdateCompanion<ExerciseRow> {
  final Value<String> id;
  final Value<String> topicId;
  final Value<String> kind;
  final Value<String> payloadJson;
  final Value<int> difficulty;
  final Value<String> tagsJson;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const ExercisesCompanion({
    this.id = const Value.absent(),
    this.topicId = const Value.absent(),
    this.kind = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExercisesCompanion.insert({
    required String id,
    required String topicId,
    required String kind,
    required String payloadJson,
    this.difficulty = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       topicId = Value(topicId),
       kind = Value(kind),
       payloadJson = Value(payloadJson);
  static Insertable<ExerciseRow> custom({
    Expression<String>? id,
    Expression<String>? topicId,
    Expression<String>? kind,
    Expression<String>? payloadJson,
    Expression<int>? difficulty,
    Expression<String>? tagsJson,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (topicId != null) 'topic_id': topicId,
      if (kind != null) 'kind': kind,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (difficulty != null) 'difficulty': difficulty,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExercisesCompanion copyWith({
    Value<String>? id,
    Value<String>? topicId,
    Value<String>? kind,
    Value<String>? payloadJson,
    Value<int>? difficulty,
    Value<String>? tagsJson,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return ExercisesCompanion(
      id: id ?? this.id,
      topicId: topicId ?? this.topicId,
      kind: kind ?? this.kind,
      payloadJson: payloadJson ?? this.payloadJson,
      difficulty: difficulty ?? this.difficulty,
      tagsJson: tagsJson ?? this.tagsJson,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (topicId.present) {
      map['topic_id'] = Variable<String>(topicId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<int>(difficulty.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExercisesCompanion(')
          ..write('id: $id, ')
          ..write('topicId: $topicId, ')
          ..write('kind: $kind, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('difficulty: $difficulty, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExerciseAttemptsTable extends ExerciseAttempts
    with TableInfo<$ExerciseAttemptsTable, AttemptRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExerciseAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _topicIdMeta = const VerificationMeta(
    'topicId',
  );
  @override
  late final GeneratedColumn<String> topicId = GeneratedColumn<String>(
    'topic_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCorrectMeta = const VerificationMeta(
    'isCorrect',
  );
  @override
  late final GeneratedColumn<bool> isCorrect = GeneratedColumn<bool>(
    'is_correct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_correct" IN (0, 1))',
    ),
  );
  static const VerificationMeta _timeMsMeta = const VerificationMeta('timeMs');
  @override
  late final GeneratedColumn<int> timeMs = GeneratedColumn<int>(
    'time_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptedAtMeta = const VerificationMeta(
    'attemptedAt',
  );
  @override
  late final GeneratedColumn<DateTime> attemptedAt = GeneratedColumn<DateTime>(
    'attempted_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _responseMeta = const VerificationMeta(
    'response',
  );
  @override
  late final GeneratedColumn<String> response = GeneratedColumn<String>(
    'response',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    exerciseId,
    topicId,
    isCorrect,
    timeMs,
    attemptedAt,
    response,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercise_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttemptRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('topic_id')) {
      context.handle(
        _topicIdMeta,
        topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta),
      );
    } else if (isInserting) {
      context.missing(_topicIdMeta);
    }
    if (data.containsKey('is_correct')) {
      context.handle(
        _isCorrectMeta,
        isCorrect.isAcceptableOrUnknown(data['is_correct']!, _isCorrectMeta),
      );
    } else if (isInserting) {
      context.missing(_isCorrectMeta);
    }
    if (data.containsKey('time_ms')) {
      context.handle(
        _timeMsMeta,
        timeMs.isAcceptableOrUnknown(data['time_ms']!, _timeMsMeta),
      );
    } else if (isInserting) {
      context.missing(_timeMsMeta);
    }
    if (data.containsKey('attempted_at')) {
      context.handle(
        _attemptedAtMeta,
        attemptedAt.isAcceptableOrUnknown(
          data['attempted_at']!,
          _attemptedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_attemptedAtMeta);
    }
    if (data.containsKey('response')) {
      context.handle(
        _responseMeta,
        response.isAcceptableOrUnknown(data['response']!, _responseMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttemptRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttemptRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic_id'],
      )!,
      isCorrect: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_correct'],
      )!,
      timeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}time_ms'],
      )!,
      attemptedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}attempted_at'],
      )!,
      response: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}response'],
      ),
    );
  }

  @override
  $ExerciseAttemptsTable createAlias(String alias) {
    return $ExerciseAttemptsTable(attachedDatabase, alias);
  }
}

class AttemptRow extends DataClass implements Insertable<AttemptRow> {
  final String id;
  final String exerciseId;
  final String topicId;
  final bool isCorrect;
  final int timeMs;
  final DateTime attemptedAt;
  final String? response;
  const AttemptRow({
    required this.id,
    required this.exerciseId,
    required this.topicId,
    required this.isCorrect,
    required this.timeMs,
    required this.attemptedAt,
    this.response,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['topic_id'] = Variable<String>(topicId);
    map['is_correct'] = Variable<bool>(isCorrect);
    map['time_ms'] = Variable<int>(timeMs);
    map['attempted_at'] = Variable<DateTime>(attemptedAt);
    if (!nullToAbsent || response != null) {
      map['response'] = Variable<String>(response);
    }
    return map;
  }

  ExerciseAttemptsCompanion toCompanion(bool nullToAbsent) {
    return ExerciseAttemptsCompanion(
      id: Value(id),
      exerciseId: Value(exerciseId),
      topicId: Value(topicId),
      isCorrect: Value(isCorrect),
      timeMs: Value(timeMs),
      attemptedAt: Value(attemptedAt),
      response: response == null && nullToAbsent
          ? const Value.absent()
          : Value(response),
    );
  }

  factory AttemptRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttemptRow(
      id: serializer.fromJson<String>(json['id']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      topicId: serializer.fromJson<String>(json['topicId']),
      isCorrect: serializer.fromJson<bool>(json['isCorrect']),
      timeMs: serializer.fromJson<int>(json['timeMs']),
      attemptedAt: serializer.fromJson<DateTime>(json['attemptedAt']),
      response: serializer.fromJson<String?>(json['response']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'topicId': serializer.toJson<String>(topicId),
      'isCorrect': serializer.toJson<bool>(isCorrect),
      'timeMs': serializer.toJson<int>(timeMs),
      'attemptedAt': serializer.toJson<DateTime>(attemptedAt),
      'response': serializer.toJson<String?>(response),
    };
  }

  AttemptRow copyWith({
    String? id,
    String? exerciseId,
    String? topicId,
    bool? isCorrect,
    int? timeMs,
    DateTime? attemptedAt,
    Value<String?> response = const Value.absent(),
  }) => AttemptRow(
    id: id ?? this.id,
    exerciseId: exerciseId ?? this.exerciseId,
    topicId: topicId ?? this.topicId,
    isCorrect: isCorrect ?? this.isCorrect,
    timeMs: timeMs ?? this.timeMs,
    attemptedAt: attemptedAt ?? this.attemptedAt,
    response: response.present ? response.value : this.response,
  );
  AttemptRow copyWithCompanion(ExerciseAttemptsCompanion data) {
    return AttemptRow(
      id: data.id.present ? data.id.value : this.id,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
      isCorrect: data.isCorrect.present ? data.isCorrect.value : this.isCorrect,
      timeMs: data.timeMs.present ? data.timeMs.value : this.timeMs,
      attemptedAt: data.attemptedAt.present
          ? data.attemptedAt.value
          : this.attemptedAt,
      response: data.response.present ? data.response.value : this.response,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttemptRow(')
          ..write('id: $id, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('topicId: $topicId, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('timeMs: $timeMs, ')
          ..write('attemptedAt: $attemptedAt, ')
          ..write('response: $response')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    exerciseId,
    topicId,
    isCorrect,
    timeMs,
    attemptedAt,
    response,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttemptRow &&
          other.id == this.id &&
          other.exerciseId == this.exerciseId &&
          other.topicId == this.topicId &&
          other.isCorrect == this.isCorrect &&
          other.timeMs == this.timeMs &&
          other.attemptedAt == this.attemptedAt &&
          other.response == this.response);
}

class ExerciseAttemptsCompanion extends UpdateCompanion<AttemptRow> {
  final Value<String> id;
  final Value<String> exerciseId;
  final Value<String> topicId;
  final Value<bool> isCorrect;
  final Value<int> timeMs;
  final Value<DateTime> attemptedAt;
  final Value<String?> response;
  final Value<int> rowid;
  const ExerciseAttemptsCompanion({
    this.id = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.topicId = const Value.absent(),
    this.isCorrect = const Value.absent(),
    this.timeMs = const Value.absent(),
    this.attemptedAt = const Value.absent(),
    this.response = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExerciseAttemptsCompanion.insert({
    required String id,
    required String exerciseId,
    required String topicId,
    required bool isCorrect,
    required int timeMs,
    required DateTime attemptedAt,
    this.response = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       exerciseId = Value(exerciseId),
       topicId = Value(topicId),
       isCorrect = Value(isCorrect),
       timeMs = Value(timeMs),
       attemptedAt = Value(attemptedAt);
  static Insertable<AttemptRow> custom({
    Expression<String>? id,
    Expression<String>? exerciseId,
    Expression<String>? topicId,
    Expression<bool>? isCorrect,
    Expression<int>? timeMs,
    Expression<DateTime>? attemptedAt,
    Expression<String>? response,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (topicId != null) 'topic_id': topicId,
      if (isCorrect != null) 'is_correct': isCorrect,
      if (timeMs != null) 'time_ms': timeMs,
      if (attemptedAt != null) 'attempted_at': attemptedAt,
      if (response != null) 'response': response,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExerciseAttemptsCompanion copyWith({
    Value<String>? id,
    Value<String>? exerciseId,
    Value<String>? topicId,
    Value<bool>? isCorrect,
    Value<int>? timeMs,
    Value<DateTime>? attemptedAt,
    Value<String?>? response,
    Value<int>? rowid,
  }) {
    return ExerciseAttemptsCompanion(
      id: id ?? this.id,
      exerciseId: exerciseId ?? this.exerciseId,
      topicId: topicId ?? this.topicId,
      isCorrect: isCorrect ?? this.isCorrect,
      timeMs: timeMs ?? this.timeMs,
      attemptedAt: attemptedAt ?? this.attemptedAt,
      response: response ?? this.response,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (topicId.present) {
      map['topic_id'] = Variable<String>(topicId.value);
    }
    if (isCorrect.present) {
      map['is_correct'] = Variable<bool>(isCorrect.value);
    }
    if (timeMs.present) {
      map['time_ms'] = Variable<int>(timeMs.value);
    }
    if (attemptedAt.present) {
      map['attempted_at'] = Variable<DateTime>(attemptedAt.value);
    }
    if (response.present) {
      map['response'] = Variable<String>(response.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('topicId: $topicId, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('timeMs: $timeMs, ')
          ..write('attemptedAt: $attemptedAt, ')
          ..write('response: $response, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserProfileTTable extends UserProfileT
    with TableInfo<$UserProfileTTable, ProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfileTTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('user'),
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themePrefMeta = const VerificationMeta(
    'themePref',
  );
  @override
  late final GeneratedColumn<String> themePref = GeneratedColumn<String>(
    'theme_pref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _dailyGoalLessonsMeta = const VerificationMeta(
    'dailyGoalLessons',
  );
  @override
  late final GeneratedColumn<int> dailyGoalLessons = GeneratedColumn<int>(
    'daily_goal_lessons',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _soundMeta = const VerificationMeta('sound');
  @override
  late final GeneratedColumn<bool> sound = GeneratedColumn<bool>(
    'sound',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sound" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hapticsMeta = const VerificationMeta(
    'haptics',
  );
  @override
  late final GeneratedColumn<bool> haptics = GeneratedColumn<bool>(
    'haptics',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("haptics" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seededAtMeta = const VerificationMeta(
    'seededAt',
  );
  @override
  late final GeneratedColumn<DateTime> seededAt = GeneratedColumn<DateTime>(
    'seeded_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _selectedDomainSlugsJsonMeta =
      const VerificationMeta('selectedDomainSlugsJson');
  @override
  late final GeneratedColumn<String> selectedDomainSlugsJson =
      GeneratedColumn<String>(
        'selected_domain_slugs_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _skillLevelsJsonMeta = const VerificationMeta(
    'skillLevelsJson',
  );
  @override
  late final GeneratedColumn<String> skillLevelsJson = GeneratedColumn<String>(
    'skill_levels_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _totalXpMeta = const VerificationMeta(
    'totalXp',
  );
  @override
  late final GeneratedColumn<int> totalXp = GeneratedColumn<int>(
    'total_xp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _currentStreakMeta = const VerificationMeta(
    'currentStreak',
  );
  @override
  late final GeneratedColumn<int> currentStreak = GeneratedColumn<int>(
    'current_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _longestStreakMeta = const VerificationMeta(
    'longestStreak',
  );
  @override
  late final GeneratedColumn<int> longestStreak = GeneratedColumn<int>(
    'longest_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastActiveDateMeta = const VerificationMeta(
    'lastActiveDate',
  );
  @override
  late final GeneratedColumn<DateTime> lastActiveDate =
      GeneratedColumn<DateTime>(
        'last_active_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    displayName,
    themePref,
    dailyGoalLessons,
    sound,
    haptics,
    createdAt,
    seededAt,
    selectedDomainSlugsJson,
    skillLevelsJson,
    totalXp,
    currentStreak,
    longestStreak,
    lastActiveDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profile_t';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    }
    if (data.containsKey('theme_pref')) {
      context.handle(
        _themePrefMeta,
        themePref.isAcceptableOrUnknown(data['theme_pref']!, _themePrefMeta),
      );
    }
    if (data.containsKey('daily_goal_lessons')) {
      context.handle(
        _dailyGoalLessonsMeta,
        dailyGoalLessons.isAcceptableOrUnknown(
          data['daily_goal_lessons']!,
          _dailyGoalLessonsMeta,
        ),
      );
    }
    if (data.containsKey('sound')) {
      context.handle(
        _soundMeta,
        sound.isAcceptableOrUnknown(data['sound']!, _soundMeta),
      );
    }
    if (data.containsKey('haptics')) {
      context.handle(
        _hapticsMeta,
        haptics.isAcceptableOrUnknown(data['haptics']!, _hapticsMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('seeded_at')) {
      context.handle(
        _seededAtMeta,
        seededAt.isAcceptableOrUnknown(data['seeded_at']!, _seededAtMeta),
      );
    }
    if (data.containsKey('selected_domain_slugs_json')) {
      context.handle(
        _selectedDomainSlugsJsonMeta,
        selectedDomainSlugsJson.isAcceptableOrUnknown(
          data['selected_domain_slugs_json']!,
          _selectedDomainSlugsJsonMeta,
        ),
      );
    }
    if (data.containsKey('skill_levels_json')) {
      context.handle(
        _skillLevelsJsonMeta,
        skillLevelsJson.isAcceptableOrUnknown(
          data['skill_levels_json']!,
          _skillLevelsJsonMeta,
        ),
      );
    }
    if (data.containsKey('total_xp')) {
      context.handle(
        _totalXpMeta,
        totalXp.isAcceptableOrUnknown(data['total_xp']!, _totalXpMeta),
      );
    }
    if (data.containsKey('current_streak')) {
      context.handle(
        _currentStreakMeta,
        currentStreak.isAcceptableOrUnknown(
          data['current_streak']!,
          _currentStreakMeta,
        ),
      );
    }
    if (data.containsKey('longest_streak')) {
      context.handle(
        _longestStreakMeta,
        longestStreak.isAcceptableOrUnknown(
          data['longest_streak']!,
          _longestStreakMeta,
        ),
      );
    }
    if (data.containsKey('last_active_date')) {
      context.handle(
        _lastActiveDateMeta,
        lastActiveDate.isAcceptableOrUnknown(
          data['last_active_date']!,
          _lastActiveDateMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      ),
      themePref: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_pref'],
      )!,
      dailyGoalLessons: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_goal_lessons'],
      )!,
      sound: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sound'],
      )!,
      haptics: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}haptics'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      seededAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}seeded_at'],
      ),
      selectedDomainSlugsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}selected_domain_slugs_json'],
      )!,
      skillLevelsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill_levels_json'],
      )!,
      totalXp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_xp'],
      )!,
      currentStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_streak'],
      )!,
      longestStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}longest_streak'],
      )!,
      lastActiveDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_active_date'],
      ),
    );
  }

  @override
  $UserProfileTTable createAlias(String alias) {
    return $UserProfileTTable(attachedDatabase, alias);
  }
}

class ProfileRow extends DataClass implements Insertable<ProfileRow> {
  final String id;
  final String? displayName;
  final String themePref;
  final int dailyGoalLessons;
  final bool sound;
  final bool haptics;
  final DateTime? createdAt;
  final DateTime? seededAt;
  final String selectedDomainSlugsJson;
  final String skillLevelsJson;
  final int totalXp;
  final int currentStreak;
  final int longestStreak;
  final DateTime? lastActiveDate;
  const ProfileRow({
    required this.id,
    this.displayName,
    required this.themePref,
    required this.dailyGoalLessons,
    required this.sound,
    required this.haptics,
    this.createdAt,
    this.seededAt,
    required this.selectedDomainSlugsJson,
    required this.skillLevelsJson,
    required this.totalXp,
    required this.currentStreak,
    required this.longestStreak,
    this.lastActiveDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || displayName != null) {
      map['display_name'] = Variable<String>(displayName);
    }
    map['theme_pref'] = Variable<String>(themePref);
    map['daily_goal_lessons'] = Variable<int>(dailyGoalLessons);
    map['sound'] = Variable<bool>(sound);
    map['haptics'] = Variable<bool>(haptics);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || seededAt != null) {
      map['seeded_at'] = Variable<DateTime>(seededAt);
    }
    map['selected_domain_slugs_json'] = Variable<String>(
      selectedDomainSlugsJson,
    );
    map['skill_levels_json'] = Variable<String>(skillLevelsJson);
    map['total_xp'] = Variable<int>(totalXp);
    map['current_streak'] = Variable<int>(currentStreak);
    map['longest_streak'] = Variable<int>(longestStreak);
    if (!nullToAbsent || lastActiveDate != null) {
      map['last_active_date'] = Variable<DateTime>(lastActiveDate);
    }
    return map;
  }

  UserProfileTCompanion toCompanion(bool nullToAbsent) {
    return UserProfileTCompanion(
      id: Value(id),
      displayName: displayName == null && nullToAbsent
          ? const Value.absent()
          : Value(displayName),
      themePref: Value(themePref),
      dailyGoalLessons: Value(dailyGoalLessons),
      sound: Value(sound),
      haptics: Value(haptics),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      seededAt: seededAt == null && nullToAbsent
          ? const Value.absent()
          : Value(seededAt),
      selectedDomainSlugsJson: Value(selectedDomainSlugsJson),
      skillLevelsJson: Value(skillLevelsJson),
      totalXp: Value(totalXp),
      currentStreak: Value(currentStreak),
      longestStreak: Value(longestStreak),
      lastActiveDate: lastActiveDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastActiveDate),
    );
  }

  factory ProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileRow(
      id: serializer.fromJson<String>(json['id']),
      displayName: serializer.fromJson<String?>(json['displayName']),
      themePref: serializer.fromJson<String>(json['themePref']),
      dailyGoalLessons: serializer.fromJson<int>(json['dailyGoalLessons']),
      sound: serializer.fromJson<bool>(json['sound']),
      haptics: serializer.fromJson<bool>(json['haptics']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      seededAt: serializer.fromJson<DateTime?>(json['seededAt']),
      selectedDomainSlugsJson: serializer.fromJson<String>(
        json['selectedDomainSlugsJson'],
      ),
      skillLevelsJson: serializer.fromJson<String>(json['skillLevelsJson']),
      totalXp: serializer.fromJson<int>(json['totalXp']),
      currentStreak: serializer.fromJson<int>(json['currentStreak']),
      longestStreak: serializer.fromJson<int>(json['longestStreak']),
      lastActiveDate: serializer.fromJson<DateTime?>(json['lastActiveDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'displayName': serializer.toJson<String?>(displayName),
      'themePref': serializer.toJson<String>(themePref),
      'dailyGoalLessons': serializer.toJson<int>(dailyGoalLessons),
      'sound': serializer.toJson<bool>(sound),
      'haptics': serializer.toJson<bool>(haptics),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'seededAt': serializer.toJson<DateTime?>(seededAt),
      'selectedDomainSlugsJson': serializer.toJson<String>(
        selectedDomainSlugsJson,
      ),
      'skillLevelsJson': serializer.toJson<String>(skillLevelsJson),
      'totalXp': serializer.toJson<int>(totalXp),
      'currentStreak': serializer.toJson<int>(currentStreak),
      'longestStreak': serializer.toJson<int>(longestStreak),
      'lastActiveDate': serializer.toJson<DateTime?>(lastActiveDate),
    };
  }

  ProfileRow copyWith({
    String? id,
    Value<String?> displayName = const Value.absent(),
    String? themePref,
    int? dailyGoalLessons,
    bool? sound,
    bool? haptics,
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> seededAt = const Value.absent(),
    String? selectedDomainSlugsJson,
    String? skillLevelsJson,
    int? totalXp,
    int? currentStreak,
    int? longestStreak,
    Value<DateTime?> lastActiveDate = const Value.absent(),
  }) => ProfileRow(
    id: id ?? this.id,
    displayName: displayName.present ? displayName.value : this.displayName,
    themePref: themePref ?? this.themePref,
    dailyGoalLessons: dailyGoalLessons ?? this.dailyGoalLessons,
    sound: sound ?? this.sound,
    haptics: haptics ?? this.haptics,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    seededAt: seededAt.present ? seededAt.value : this.seededAt,
    selectedDomainSlugsJson:
        selectedDomainSlugsJson ?? this.selectedDomainSlugsJson,
    skillLevelsJson: skillLevelsJson ?? this.skillLevelsJson,
    totalXp: totalXp ?? this.totalXp,
    currentStreak: currentStreak ?? this.currentStreak,
    longestStreak: longestStreak ?? this.longestStreak,
    lastActiveDate: lastActiveDate.present
        ? lastActiveDate.value
        : this.lastActiveDate,
  );
  ProfileRow copyWithCompanion(UserProfileTCompanion data) {
    return ProfileRow(
      id: data.id.present ? data.id.value : this.id,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      themePref: data.themePref.present ? data.themePref.value : this.themePref,
      dailyGoalLessons: data.dailyGoalLessons.present
          ? data.dailyGoalLessons.value
          : this.dailyGoalLessons,
      sound: data.sound.present ? data.sound.value : this.sound,
      haptics: data.haptics.present ? data.haptics.value : this.haptics,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      seededAt: data.seededAt.present ? data.seededAt.value : this.seededAt,
      selectedDomainSlugsJson: data.selectedDomainSlugsJson.present
          ? data.selectedDomainSlugsJson.value
          : this.selectedDomainSlugsJson,
      skillLevelsJson: data.skillLevelsJson.present
          ? data.skillLevelsJson.value
          : this.skillLevelsJson,
      totalXp: data.totalXp.present ? data.totalXp.value : this.totalXp,
      currentStreak: data.currentStreak.present
          ? data.currentStreak.value
          : this.currentStreak,
      longestStreak: data.longestStreak.present
          ? data.longestStreak.value
          : this.longestStreak,
      lastActiveDate: data.lastActiveDate.present
          ? data.lastActiveDate.value
          : this.lastActiveDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileRow(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('themePref: $themePref, ')
          ..write('dailyGoalLessons: $dailyGoalLessons, ')
          ..write('sound: $sound, ')
          ..write('haptics: $haptics, ')
          ..write('createdAt: $createdAt, ')
          ..write('seededAt: $seededAt, ')
          ..write('selectedDomainSlugsJson: $selectedDomainSlugsJson, ')
          ..write('skillLevelsJson: $skillLevelsJson, ')
          ..write('totalXp: $totalXp, ')
          ..write('currentStreak: $currentStreak, ')
          ..write('longestStreak: $longestStreak, ')
          ..write('lastActiveDate: $lastActiveDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    displayName,
    themePref,
    dailyGoalLessons,
    sound,
    haptics,
    createdAt,
    seededAt,
    selectedDomainSlugsJson,
    skillLevelsJson,
    totalXp,
    currentStreak,
    longestStreak,
    lastActiveDate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileRow &&
          other.id == this.id &&
          other.displayName == this.displayName &&
          other.themePref == this.themePref &&
          other.dailyGoalLessons == this.dailyGoalLessons &&
          other.sound == this.sound &&
          other.haptics == this.haptics &&
          other.createdAt == this.createdAt &&
          other.seededAt == this.seededAt &&
          other.selectedDomainSlugsJson == this.selectedDomainSlugsJson &&
          other.skillLevelsJson == this.skillLevelsJson &&
          other.totalXp == this.totalXp &&
          other.currentStreak == this.currentStreak &&
          other.longestStreak == this.longestStreak &&
          other.lastActiveDate == this.lastActiveDate);
}

class UserProfileTCompanion extends UpdateCompanion<ProfileRow> {
  final Value<String> id;
  final Value<String?> displayName;
  final Value<String> themePref;
  final Value<int> dailyGoalLessons;
  final Value<bool> sound;
  final Value<bool> haptics;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> seededAt;
  final Value<String> selectedDomainSlugsJson;
  final Value<String> skillLevelsJson;
  final Value<int> totalXp;
  final Value<int> currentStreak;
  final Value<int> longestStreak;
  final Value<DateTime?> lastActiveDate;
  final Value<int> rowid;
  const UserProfileTCompanion({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.themePref = const Value.absent(),
    this.dailyGoalLessons = const Value.absent(),
    this.sound = const Value.absent(),
    this.haptics = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.seededAt = const Value.absent(),
    this.selectedDomainSlugsJson = const Value.absent(),
    this.skillLevelsJson = const Value.absent(),
    this.totalXp = const Value.absent(),
    this.currentStreak = const Value.absent(),
    this.longestStreak = const Value.absent(),
    this.lastActiveDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProfileTCompanion.insert({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.themePref = const Value.absent(),
    this.dailyGoalLessons = const Value.absent(),
    this.sound = const Value.absent(),
    this.haptics = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.seededAt = const Value.absent(),
    this.selectedDomainSlugsJson = const Value.absent(),
    this.skillLevelsJson = const Value.absent(),
    this.totalXp = const Value.absent(),
    this.currentStreak = const Value.absent(),
    this.longestStreak = const Value.absent(),
    this.lastActiveDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<ProfileRow> custom({
    Expression<String>? id,
    Expression<String>? displayName,
    Expression<String>? themePref,
    Expression<int>? dailyGoalLessons,
    Expression<bool>? sound,
    Expression<bool>? haptics,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? seededAt,
    Expression<String>? selectedDomainSlugsJson,
    Expression<String>? skillLevelsJson,
    Expression<int>? totalXp,
    Expression<int>? currentStreak,
    Expression<int>? longestStreak,
    Expression<DateTime>? lastActiveDate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (displayName != null) 'display_name': displayName,
      if (themePref != null) 'theme_pref': themePref,
      if (dailyGoalLessons != null) 'daily_goal_lessons': dailyGoalLessons,
      if (sound != null) 'sound': sound,
      if (haptics != null) 'haptics': haptics,
      if (createdAt != null) 'created_at': createdAt,
      if (seededAt != null) 'seeded_at': seededAt,
      if (selectedDomainSlugsJson != null)
        'selected_domain_slugs_json': selectedDomainSlugsJson,
      if (skillLevelsJson != null) 'skill_levels_json': skillLevelsJson,
      if (totalXp != null) 'total_xp': totalXp,
      if (currentStreak != null) 'current_streak': currentStreak,
      if (longestStreak != null) 'longest_streak': longestStreak,
      if (lastActiveDate != null) 'last_active_date': lastActiveDate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProfileTCompanion copyWith({
    Value<String>? id,
    Value<String?>? displayName,
    Value<String>? themePref,
    Value<int>? dailyGoalLessons,
    Value<bool>? sound,
    Value<bool>? haptics,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? seededAt,
    Value<String>? selectedDomainSlugsJson,
    Value<String>? skillLevelsJson,
    Value<int>? totalXp,
    Value<int>? currentStreak,
    Value<int>? longestStreak,
    Value<DateTime?>? lastActiveDate,
    Value<int>? rowid,
  }) {
    return UserProfileTCompanion(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      themePref: themePref ?? this.themePref,
      dailyGoalLessons: dailyGoalLessons ?? this.dailyGoalLessons,
      sound: sound ?? this.sound,
      haptics: haptics ?? this.haptics,
      createdAt: createdAt ?? this.createdAt,
      seededAt: seededAt ?? this.seededAt,
      selectedDomainSlugsJson:
          selectedDomainSlugsJson ?? this.selectedDomainSlugsJson,
      skillLevelsJson: skillLevelsJson ?? this.skillLevelsJson,
      totalXp: totalXp ?? this.totalXp,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (themePref.present) {
      map['theme_pref'] = Variable<String>(themePref.value);
    }
    if (dailyGoalLessons.present) {
      map['daily_goal_lessons'] = Variable<int>(dailyGoalLessons.value);
    }
    if (sound.present) {
      map['sound'] = Variable<bool>(sound.value);
    }
    if (haptics.present) {
      map['haptics'] = Variable<bool>(haptics.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (seededAt.present) {
      map['seeded_at'] = Variable<DateTime>(seededAt.value);
    }
    if (selectedDomainSlugsJson.present) {
      map['selected_domain_slugs_json'] = Variable<String>(
        selectedDomainSlugsJson.value,
      );
    }
    if (skillLevelsJson.present) {
      map['skill_levels_json'] = Variable<String>(skillLevelsJson.value);
    }
    if (totalXp.present) {
      map['total_xp'] = Variable<int>(totalXp.value);
    }
    if (currentStreak.present) {
      map['current_streak'] = Variable<int>(currentStreak.value);
    }
    if (longestStreak.present) {
      map['longest_streak'] = Variable<int>(longestStreak.value);
    }
    if (lastActiveDate.present) {
      map['last_active_date'] = Variable<DateTime>(lastActiveDate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileTCompanion(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('themePref: $themePref, ')
          ..write('dailyGoalLessons: $dailyGoalLessons, ')
          ..write('sound: $sound, ')
          ..write('haptics: $haptics, ')
          ..write('createdAt: $createdAt, ')
          ..write('seededAt: $seededAt, ')
          ..write('selectedDomainSlugsJson: $selectedDomainSlugsJson, ')
          ..write('skillLevelsJson: $skillLevelsJson, ')
          ..write('totalXp: $totalXp, ')
          ..write('currentStreak: $currentStreak, ')
          ..write('longestStreak: $longestStreak, ')
          ..write('lastActiveDate: $lastActiveDate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserProgressTTable extends UserProgressT
    with TableInfo<$UserProgressTTable, ProgressRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProgressTTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _topicIdMeta = const VerificationMeta(
    'topicId',
  );
  @override
  late final GeneratedColumn<String> topicId = GeneratedColumn<String>(
    'topic_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _masteryLevelMeta = const VerificationMeta(
    'masteryLevel',
  );
  @override
  late final GeneratedColumn<int> masteryLevel = GeneratedColumn<int>(
    'mastery_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalAttemptsMeta = const VerificationMeta(
    'totalAttempts',
  );
  @override
  late final GeneratedColumn<int> totalAttempts = GeneratedColumn<int>(
    'total_attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _correctAttemptsMeta = const VerificationMeta(
    'correctAttempts',
  );
  @override
  late final GeneratedColumn<int> correctAttempts = GeneratedColumn<int>(
    'correct_attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastAttemptAtMeta = const VerificationMeta(
    'lastAttemptAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastAttemptAt =
      GeneratedColumn<DateTime>(
        'last_attempt_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    topicId,
    masteryLevel,
    totalAttempts,
    correctAttempts,
    lastAttemptAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_progress_t';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgressRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('topic_id')) {
      context.handle(
        _topicIdMeta,
        topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta),
      );
    } else if (isInserting) {
      context.missing(_topicIdMeta);
    }
    if (data.containsKey('mastery_level')) {
      context.handle(
        _masteryLevelMeta,
        masteryLevel.isAcceptableOrUnknown(
          data['mastery_level']!,
          _masteryLevelMeta,
        ),
      );
    }
    if (data.containsKey('total_attempts')) {
      context.handle(
        _totalAttemptsMeta,
        totalAttempts.isAcceptableOrUnknown(
          data['total_attempts']!,
          _totalAttemptsMeta,
        ),
      );
    }
    if (data.containsKey('correct_attempts')) {
      context.handle(
        _correctAttemptsMeta,
        correctAttempts.isAcceptableOrUnknown(
          data['correct_attempts']!,
          _correctAttemptsMeta,
        ),
      );
    }
    if (data.containsKey('last_attempt_at')) {
      context.handle(
        _lastAttemptAtMeta,
        lastAttemptAt.isAcceptableOrUnknown(
          data['last_attempt_at']!,
          _lastAttemptAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {topicId};
  @override
  ProgressRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgressRow(
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic_id'],
      )!,
      masteryLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mastery_level'],
      )!,
      totalAttempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_attempts'],
      )!,
      correctAttempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}correct_attempts'],
      )!,
      lastAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_attempt_at'],
      ),
    );
  }

  @override
  $UserProgressTTable createAlias(String alias) {
    return $UserProgressTTable(attachedDatabase, alias);
  }
}

class ProgressRow extends DataClass implements Insertable<ProgressRow> {
  final String topicId;
  final int masteryLevel;
  final int totalAttempts;
  final int correctAttempts;
  final DateTime? lastAttemptAt;
  const ProgressRow({
    required this.topicId,
    required this.masteryLevel,
    required this.totalAttempts,
    required this.correctAttempts,
    this.lastAttemptAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['topic_id'] = Variable<String>(topicId);
    map['mastery_level'] = Variable<int>(masteryLevel);
    map['total_attempts'] = Variable<int>(totalAttempts);
    map['correct_attempts'] = Variable<int>(correctAttempts);
    if (!nullToAbsent || lastAttemptAt != null) {
      map['last_attempt_at'] = Variable<DateTime>(lastAttemptAt);
    }
    return map;
  }

  UserProgressTCompanion toCompanion(bool nullToAbsent) {
    return UserProgressTCompanion(
      topicId: Value(topicId),
      masteryLevel: Value(masteryLevel),
      totalAttempts: Value(totalAttempts),
      correctAttempts: Value(correctAttempts),
      lastAttemptAt: lastAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAttemptAt),
    );
  }

  factory ProgressRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgressRow(
      topicId: serializer.fromJson<String>(json['topicId']),
      masteryLevel: serializer.fromJson<int>(json['masteryLevel']),
      totalAttempts: serializer.fromJson<int>(json['totalAttempts']),
      correctAttempts: serializer.fromJson<int>(json['correctAttempts']),
      lastAttemptAt: serializer.fromJson<DateTime?>(json['lastAttemptAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'topicId': serializer.toJson<String>(topicId),
      'masteryLevel': serializer.toJson<int>(masteryLevel),
      'totalAttempts': serializer.toJson<int>(totalAttempts),
      'correctAttempts': serializer.toJson<int>(correctAttempts),
      'lastAttemptAt': serializer.toJson<DateTime?>(lastAttemptAt),
    };
  }

  ProgressRow copyWith({
    String? topicId,
    int? masteryLevel,
    int? totalAttempts,
    int? correctAttempts,
    Value<DateTime?> lastAttemptAt = const Value.absent(),
  }) => ProgressRow(
    topicId: topicId ?? this.topicId,
    masteryLevel: masteryLevel ?? this.masteryLevel,
    totalAttempts: totalAttempts ?? this.totalAttempts,
    correctAttempts: correctAttempts ?? this.correctAttempts,
    lastAttemptAt: lastAttemptAt.present
        ? lastAttemptAt.value
        : this.lastAttemptAt,
  );
  ProgressRow copyWithCompanion(UserProgressTCompanion data) {
    return ProgressRow(
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
      masteryLevel: data.masteryLevel.present
          ? data.masteryLevel.value
          : this.masteryLevel,
      totalAttempts: data.totalAttempts.present
          ? data.totalAttempts.value
          : this.totalAttempts,
      correctAttempts: data.correctAttempts.present
          ? data.correctAttempts.value
          : this.correctAttempts,
      lastAttemptAt: data.lastAttemptAt.present
          ? data.lastAttemptAt.value
          : this.lastAttemptAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgressRow(')
          ..write('topicId: $topicId, ')
          ..write('masteryLevel: $masteryLevel, ')
          ..write('totalAttempts: $totalAttempts, ')
          ..write('correctAttempts: $correctAttempts, ')
          ..write('lastAttemptAt: $lastAttemptAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    topicId,
    masteryLevel,
    totalAttempts,
    correctAttempts,
    lastAttemptAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgressRow &&
          other.topicId == this.topicId &&
          other.masteryLevel == this.masteryLevel &&
          other.totalAttempts == this.totalAttempts &&
          other.correctAttempts == this.correctAttempts &&
          other.lastAttemptAt == this.lastAttemptAt);
}

class UserProgressTCompanion extends UpdateCompanion<ProgressRow> {
  final Value<String> topicId;
  final Value<int> masteryLevel;
  final Value<int> totalAttempts;
  final Value<int> correctAttempts;
  final Value<DateTime?> lastAttemptAt;
  final Value<int> rowid;
  const UserProgressTCompanion({
    this.topicId = const Value.absent(),
    this.masteryLevel = const Value.absent(),
    this.totalAttempts = const Value.absent(),
    this.correctAttempts = const Value.absent(),
    this.lastAttemptAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProgressTCompanion.insert({
    required String topicId,
    this.masteryLevel = const Value.absent(),
    this.totalAttempts = const Value.absent(),
    this.correctAttempts = const Value.absent(),
    this.lastAttemptAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : topicId = Value(topicId);
  static Insertable<ProgressRow> custom({
    Expression<String>? topicId,
    Expression<int>? masteryLevel,
    Expression<int>? totalAttempts,
    Expression<int>? correctAttempts,
    Expression<DateTime>? lastAttemptAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (topicId != null) 'topic_id': topicId,
      if (masteryLevel != null) 'mastery_level': masteryLevel,
      if (totalAttempts != null) 'total_attempts': totalAttempts,
      if (correctAttempts != null) 'correct_attempts': correctAttempts,
      if (lastAttemptAt != null) 'last_attempt_at': lastAttemptAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProgressTCompanion copyWith({
    Value<String>? topicId,
    Value<int>? masteryLevel,
    Value<int>? totalAttempts,
    Value<int>? correctAttempts,
    Value<DateTime?>? lastAttemptAt,
    Value<int>? rowid,
  }) {
    return UserProgressTCompanion(
      topicId: topicId ?? this.topicId,
      masteryLevel: masteryLevel ?? this.masteryLevel,
      totalAttempts: totalAttempts ?? this.totalAttempts,
      correctAttempts: correctAttempts ?? this.correctAttempts,
      lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (topicId.present) {
      map['topic_id'] = Variable<String>(topicId.value);
    }
    if (masteryLevel.present) {
      map['mastery_level'] = Variable<int>(masteryLevel.value);
    }
    if (totalAttempts.present) {
      map['total_attempts'] = Variable<int>(totalAttempts.value);
    }
    if (correctAttempts.present) {
      map['correct_attempts'] = Variable<int>(correctAttempts.value);
    }
    if (lastAttemptAt.present) {
      map['last_attempt_at'] = Variable<DateTime>(lastAttemptAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProgressTCompanion(')
          ..write('topicId: $topicId, ')
          ..write('masteryLevel: $masteryLevel, ')
          ..write('totalAttempts: $totalAttempts, ')
          ..write('correctAttempts: $correctAttempts, ')
          ..write('lastAttemptAt: $lastAttemptAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SrsScheduleTTable extends SrsScheduleT
    with TableInfo<$SrsScheduleTTable, SrsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SrsScheduleTTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _topicIdMeta = const VerificationMeta(
    'topicId',
  );
  @override
  late final GeneratedColumn<String> topicId = GeneratedColumn<String>(
    'topic_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _easinessMeta = const VerificationMeta(
    'easiness',
  );
  @override
  late final GeneratedColumn<double> easiness = GeneratedColumn<double>(
    'easiness',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(2.5),
  );
  static const VerificationMeta _intervalDaysMeta = const VerificationMeta(
    'intervalDays',
  );
  @override
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
    'interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _repetitionsMeta = const VerificationMeta(
    'repetitions',
  );
  @override
  late final GeneratedColumn<int> repetitions = GeneratedColumn<int>(
    'repetitions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    topicId,
    easiness,
    intervalDays,
    repetitions,
    dueAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'srs_schedule_t';
  @override
  VerificationContext validateIntegrity(
    Insertable<SrsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('topic_id')) {
      context.handle(
        _topicIdMeta,
        topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta),
      );
    } else if (isInserting) {
      context.missing(_topicIdMeta);
    }
    if (data.containsKey('easiness')) {
      context.handle(
        _easinessMeta,
        easiness.isAcceptableOrUnknown(data['easiness']!, _easinessMeta),
      );
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('repetitions')) {
      context.handle(
        _repetitionsMeta,
        repetitions.isAcceptableOrUnknown(
          data['repetitions']!,
          _repetitionsMeta,
        ),
      );
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {topicId};
  @override
  SrsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SrsRow(
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic_id'],
      )!,
      easiness: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}easiness'],
      )!,
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      repetitions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repetitions'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      ),
    );
  }

  @override
  $SrsScheduleTTable createAlias(String alias) {
    return $SrsScheduleTTable(attachedDatabase, alias);
  }
}

class SrsRow extends DataClass implements Insertable<SrsRow> {
  final String topicId;
  final double easiness;
  final int intervalDays;
  final int repetitions;
  final DateTime? dueAt;
  const SrsRow({
    required this.topicId,
    required this.easiness,
    required this.intervalDays,
    required this.repetitions,
    this.dueAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['topic_id'] = Variable<String>(topicId);
    map['easiness'] = Variable<double>(easiness);
    map['interval_days'] = Variable<int>(intervalDays);
    map['repetitions'] = Variable<int>(repetitions);
    if (!nullToAbsent || dueAt != null) {
      map['due_at'] = Variable<DateTime>(dueAt);
    }
    return map;
  }

  SrsScheduleTCompanion toCompanion(bool nullToAbsent) {
    return SrsScheduleTCompanion(
      topicId: Value(topicId),
      easiness: Value(easiness),
      intervalDays: Value(intervalDays),
      repetitions: Value(repetitions),
      dueAt: dueAt == null && nullToAbsent
          ? const Value.absent()
          : Value(dueAt),
    );
  }

  factory SrsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SrsRow(
      topicId: serializer.fromJson<String>(json['topicId']),
      easiness: serializer.fromJson<double>(json['easiness']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      repetitions: serializer.fromJson<int>(json['repetitions']),
      dueAt: serializer.fromJson<DateTime?>(json['dueAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'topicId': serializer.toJson<String>(topicId),
      'easiness': serializer.toJson<double>(easiness),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'repetitions': serializer.toJson<int>(repetitions),
      'dueAt': serializer.toJson<DateTime?>(dueAt),
    };
  }

  SrsRow copyWith({
    String? topicId,
    double? easiness,
    int? intervalDays,
    int? repetitions,
    Value<DateTime?> dueAt = const Value.absent(),
  }) => SrsRow(
    topicId: topicId ?? this.topicId,
    easiness: easiness ?? this.easiness,
    intervalDays: intervalDays ?? this.intervalDays,
    repetitions: repetitions ?? this.repetitions,
    dueAt: dueAt.present ? dueAt.value : this.dueAt,
  );
  SrsRow copyWithCompanion(SrsScheduleTCompanion data) {
    return SrsRow(
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
      easiness: data.easiness.present ? data.easiness.value : this.easiness,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      repetitions: data.repetitions.present
          ? data.repetitions.value
          : this.repetitions,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SrsRow(')
          ..write('topicId: $topicId, ')
          ..write('easiness: $easiness, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('repetitions: $repetitions, ')
          ..write('dueAt: $dueAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(topicId, easiness, intervalDays, repetitions, dueAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SrsRow &&
          other.topicId == this.topicId &&
          other.easiness == this.easiness &&
          other.intervalDays == this.intervalDays &&
          other.repetitions == this.repetitions &&
          other.dueAt == this.dueAt);
}

class SrsScheduleTCompanion extends UpdateCompanion<SrsRow> {
  final Value<String> topicId;
  final Value<double> easiness;
  final Value<int> intervalDays;
  final Value<int> repetitions;
  final Value<DateTime?> dueAt;
  final Value<int> rowid;
  const SrsScheduleTCompanion({
    this.topicId = const Value.absent(),
    this.easiness = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SrsScheduleTCompanion.insert({
    required String topicId,
    this.easiness = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : topicId = Value(topicId);
  static Insertable<SrsRow> custom({
    Expression<String>? topicId,
    Expression<double>? easiness,
    Expression<int>? intervalDays,
    Expression<int>? repetitions,
    Expression<DateTime>? dueAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (topicId != null) 'topic_id': topicId,
      if (easiness != null) 'easiness': easiness,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (repetitions != null) 'repetitions': repetitions,
      if (dueAt != null) 'due_at': dueAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SrsScheduleTCompanion copyWith({
    Value<String>? topicId,
    Value<double>? easiness,
    Value<int>? intervalDays,
    Value<int>? repetitions,
    Value<DateTime?>? dueAt,
    Value<int>? rowid,
  }) {
    return SrsScheduleTCompanion(
      topicId: topicId ?? this.topicId,
      easiness: easiness ?? this.easiness,
      intervalDays: intervalDays ?? this.intervalDays,
      repetitions: repetitions ?? this.repetitions,
      dueAt: dueAt ?? this.dueAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (topicId.present) {
      map['topic_id'] = Variable<String>(topicId.value);
    }
    if (easiness.present) {
      map['easiness'] = Variable<double>(easiness.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (repetitions.present) {
      map['repetitions'] = Variable<int>(repetitions.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SrsScheduleTCompanion(')
          ..write('topicId: $topicId, ')
          ..write('easiness: $easiness, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('repetitions: $repetitions, ')
          ..write('dueAt: $dueAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DomainsTable domains = $DomainsTable(this);
  late final $ModulesTable modules = $ModulesTable(this);
  late final $TopicsTable topics = $TopicsTable(this);
  late final $ExercisesTable exercises = $ExercisesTable(this);
  late final $ExerciseAttemptsTable exerciseAttempts = $ExerciseAttemptsTable(
    this,
  );
  late final $UserProfileTTable userProfileT = $UserProfileTTable(this);
  late final $UserProgressTTable userProgressT = $UserProgressTTable(this);
  late final $SrsScheduleTTable srsScheduleT = $SrsScheduleTTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    domains,
    modules,
    topics,
    exercises,
    exerciseAttempts,
    userProfileT,
    userProgressT,
    srsScheduleT,
  ];
}

typedef $$DomainsTableCreateCompanionBuilder =
    DomainsCompanion Function({
      required String id,
      required String slug,
      required String name,
      required String blurb,
      required String accentColor,
      required String iconKey,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$DomainsTableUpdateCompanionBuilder =
    DomainsCompanion Function({
      Value<String> id,
      Value<String> slug,
      Value<String> name,
      Value<String> blurb,
      Value<String> accentColor,
      Value<String> iconKey,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$DomainsTableReferences
    extends BaseReferences<_$AppDatabase, $DomainsTable, DomainRow> {
  $$DomainsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ModulesTable, List<ModuleRow>> _modulesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.modules,
    aliasName: $_aliasNameGenerator(db.domains.id, db.modules.domainId),
  );

  $$ModulesTableProcessedTableManager get modulesRefs {
    final manager = $$ModulesTableTableManager(
      $_db,
      $_db.modules,
    ).filter((f) => f.domainId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_modulesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DomainsTableFilterComposer
    extends Composer<_$AppDatabase, $DomainsTable> {
  $$DomainsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blurb => $composableBuilder(
    column: $table.blurb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accentColor => $composableBuilder(
    column: $table.accentColor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> modulesRefs(
    Expression<bool> Function($$ModulesTableFilterComposer f) f,
  ) {
    final $$ModulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.modules,
      getReferencedColumn: (t) => t.domainId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModulesTableFilterComposer(
            $db: $db,
            $table: $db.modules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DomainsTableOrderingComposer
    extends Composer<_$AppDatabase, $DomainsTable> {
  $$DomainsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blurb => $composableBuilder(
    column: $table.blurb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accentColor => $composableBuilder(
    column: $table.accentColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DomainsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DomainsTable> {
  $$DomainsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get blurb =>
      $composableBuilder(column: $table.blurb, builder: (column) => column);

  GeneratedColumn<String> get accentColor => $composableBuilder(
    column: $table.accentColor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> modulesRefs<T extends Object>(
    Expression<T> Function($$ModulesTableAnnotationComposer a) f,
  ) {
    final $$ModulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.modules,
      getReferencedColumn: (t) => t.domainId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModulesTableAnnotationComposer(
            $db: $db,
            $table: $db.modules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DomainsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DomainsTable,
          DomainRow,
          $$DomainsTableFilterComposer,
          $$DomainsTableOrderingComposer,
          $$DomainsTableAnnotationComposer,
          $$DomainsTableCreateCompanionBuilder,
          $$DomainsTableUpdateCompanionBuilder,
          (DomainRow, $$DomainsTableReferences),
          DomainRow,
          PrefetchHooks Function({bool modulesRefs})
        > {
  $$DomainsTableTableManager(_$AppDatabase db, $DomainsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DomainsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DomainsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DomainsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> blurb = const Value.absent(),
                Value<String> accentColor = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DomainsCompanion(
                id: id,
                slug: slug,
                name: name,
                blurb: blurb,
                accentColor: accentColor,
                iconKey: iconKey,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String slug,
                required String name,
                required String blurb,
                required String accentColor,
                required String iconKey,
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DomainsCompanion.insert(
                id: id,
                slug: slug,
                name: name,
                blurb: blurb,
                accentColor: accentColor,
                iconKey: iconKey,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DomainsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({modulesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (modulesRefs) db.modules],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (modulesRefs)
                    await $_getPrefetchedData<
                      DomainRow,
                      $DomainsTable,
                      ModuleRow
                    >(
                      currentTable: table,
                      referencedTable: $$DomainsTableReferences
                          ._modulesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DomainsTableReferences(db, table, p0).modulesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.domainId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DomainsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DomainsTable,
      DomainRow,
      $$DomainsTableFilterComposer,
      $$DomainsTableOrderingComposer,
      $$DomainsTableAnnotationComposer,
      $$DomainsTableCreateCompanionBuilder,
      $$DomainsTableUpdateCompanionBuilder,
      (DomainRow, $$DomainsTableReferences),
      DomainRow,
      PrefetchHooks Function({bool modulesRefs})
    >;
typedef $$ModulesTableCreateCompanionBuilder =
    ModulesCompanion Function({
      required String id,
      required String domainId,
      required int sortOrder,
      required String title,
      required String blurb,
      Value<String> prerequisiteIdsJson,
      Value<int> rowid,
    });
typedef $$ModulesTableUpdateCompanionBuilder =
    ModulesCompanion Function({
      Value<String> id,
      Value<String> domainId,
      Value<int> sortOrder,
      Value<String> title,
      Value<String> blurb,
      Value<String> prerequisiteIdsJson,
      Value<int> rowid,
    });

final class $$ModulesTableReferences
    extends BaseReferences<_$AppDatabase, $ModulesTable, ModuleRow> {
  $$ModulesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DomainsTable _domainIdTable(_$AppDatabase db) => db.domains
      .createAlias($_aliasNameGenerator(db.modules.domainId, db.domains.id));

  $$DomainsTableProcessedTableManager get domainId {
    final $_column = $_itemColumn<String>('domain_id')!;

    final manager = $$DomainsTableTableManager(
      $_db,
      $_db.domains,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_domainIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TopicsTable, List<TopicRow>> _topicsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.topics,
    aliasName: $_aliasNameGenerator(db.modules.id, db.topics.moduleId),
  );

  $$TopicsTableProcessedTableManager get topicsRefs {
    final manager = $$TopicsTableTableManager(
      $_db,
      $_db.topics,
    ).filter((f) => f.moduleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_topicsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ModulesTableFilterComposer
    extends Composer<_$AppDatabase, $ModulesTable> {
  $$ModulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blurb => $composableBuilder(
    column: $table.blurb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prerequisiteIdsJson => $composableBuilder(
    column: $table.prerequisiteIdsJson,
    builder: (column) => ColumnFilters(column),
  );

  $$DomainsTableFilterComposer get domainId {
    final $$DomainsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.domainId,
      referencedTable: $db.domains,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DomainsTableFilterComposer(
            $db: $db,
            $table: $db.domains,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> topicsRefs(
    Expression<bool> Function($$TopicsTableFilterComposer f) f,
  ) {
    final $$TopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.moduleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableFilterComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ModulesTableOrderingComposer
    extends Composer<_$AppDatabase, $ModulesTable> {
  $$ModulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blurb => $composableBuilder(
    column: $table.blurb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prerequisiteIdsJson => $composableBuilder(
    column: $table.prerequisiteIdsJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$DomainsTableOrderingComposer get domainId {
    final $$DomainsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.domainId,
      referencedTable: $db.domains,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DomainsTableOrderingComposer(
            $db: $db,
            $table: $db.domains,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ModulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ModulesTable> {
  $$ModulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get blurb =>
      $composableBuilder(column: $table.blurb, builder: (column) => column);

  GeneratedColumn<String> get prerequisiteIdsJson => $composableBuilder(
    column: $table.prerequisiteIdsJson,
    builder: (column) => column,
  );

  $$DomainsTableAnnotationComposer get domainId {
    final $$DomainsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.domainId,
      referencedTable: $db.domains,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DomainsTableAnnotationComposer(
            $db: $db,
            $table: $db.domains,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> topicsRefs<T extends Object>(
    Expression<T> Function($$TopicsTableAnnotationComposer a) f,
  ) {
    final $$TopicsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.moduleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableAnnotationComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ModulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ModulesTable,
          ModuleRow,
          $$ModulesTableFilterComposer,
          $$ModulesTableOrderingComposer,
          $$ModulesTableAnnotationComposer,
          $$ModulesTableCreateCompanionBuilder,
          $$ModulesTableUpdateCompanionBuilder,
          (ModuleRow, $$ModulesTableReferences),
          ModuleRow,
          PrefetchHooks Function({bool domainId, bool topicsRefs})
        > {
  $$ModulesTableTableManager(_$AppDatabase db, $ModulesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ModulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ModulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ModulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> domainId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> blurb = const Value.absent(),
                Value<String> prerequisiteIdsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ModulesCompanion(
                id: id,
                domainId: domainId,
                sortOrder: sortOrder,
                title: title,
                blurb: blurb,
                prerequisiteIdsJson: prerequisiteIdsJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String domainId,
                required int sortOrder,
                required String title,
                required String blurb,
                Value<String> prerequisiteIdsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ModulesCompanion.insert(
                id: id,
                domainId: domainId,
                sortOrder: sortOrder,
                title: title,
                blurb: blurb,
                prerequisiteIdsJson: prerequisiteIdsJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ModulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({domainId = false, topicsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (topicsRefs) db.topics],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (domainId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.domainId,
                                referencedTable: $$ModulesTableReferences
                                    ._domainIdTable(db),
                                referencedColumn: $$ModulesTableReferences
                                    ._domainIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (topicsRefs)
                    await $_getPrefetchedData<
                      ModuleRow,
                      $ModulesTable,
                      TopicRow
                    >(
                      currentTable: table,
                      referencedTable: $$ModulesTableReferences
                          ._topicsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ModulesTableReferences(db, table, p0).topicsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.moduleId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ModulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ModulesTable,
      ModuleRow,
      $$ModulesTableFilterComposer,
      $$ModulesTableOrderingComposer,
      $$ModulesTableAnnotationComposer,
      $$ModulesTableCreateCompanionBuilder,
      $$ModulesTableUpdateCompanionBuilder,
      (ModuleRow, $$ModulesTableReferences),
      ModuleRow,
      PrefetchHooks Function({bool domainId, bool topicsRefs})
    >;
typedef $$TopicsTableCreateCompanionBuilder =
    TopicsCompanion Function({
      required String id,
      required String moduleId,
      required int sortOrder,
      required String title,
      required String conceptMd,
      required String useCaseMd,
      required String walkthroughBlocksJson,
      Value<int> estMinutes,
      Value<String> tagsJson,
      Value<int> rowid,
    });
typedef $$TopicsTableUpdateCompanionBuilder =
    TopicsCompanion Function({
      Value<String> id,
      Value<String> moduleId,
      Value<int> sortOrder,
      Value<String> title,
      Value<String> conceptMd,
      Value<String> useCaseMd,
      Value<String> walkthroughBlocksJson,
      Value<int> estMinutes,
      Value<String> tagsJson,
      Value<int> rowid,
    });

final class $$TopicsTableReferences
    extends BaseReferences<_$AppDatabase, $TopicsTable, TopicRow> {
  $$TopicsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ModulesTable _moduleIdTable(_$AppDatabase db) => db.modules
      .createAlias($_aliasNameGenerator(db.topics.moduleId, db.modules.id));

  $$ModulesTableProcessedTableManager get moduleId {
    final $_column = $_itemColumn<String>('module_id')!;

    final manager = $$ModulesTableTableManager(
      $_db,
      $_db.modules,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_moduleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ExercisesTable, List<ExerciseRow>>
  _exercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.exercises,
    aliasName: $_aliasNameGenerator(db.topics.id, db.exercises.topicId),
  );

  $$ExercisesTableProcessedTableManager get exercisesRefs {
    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.topicId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_exercisesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TopicsTableFilterComposer
    extends Composer<_$AppDatabase, $TopicsTable> {
  $$TopicsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conceptMd => $composableBuilder(
    column: $table.conceptMd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get useCaseMd => $composableBuilder(
    column: $table.useCaseMd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get walkthroughBlocksJson => $composableBuilder(
    column: $table.walkthroughBlocksJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estMinutes => $composableBuilder(
    column: $table.estMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  $$ModulesTableFilterComposer get moduleId {
    final $$ModulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.moduleId,
      referencedTable: $db.modules,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModulesTableFilterComposer(
            $db: $db,
            $table: $db.modules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> exercisesRefs(
    Expression<bool> Function($$ExercisesTableFilterComposer f) f,
  ) {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.topicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TopicsTableOrderingComposer
    extends Composer<_$AppDatabase, $TopicsTable> {
  $$TopicsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conceptMd => $composableBuilder(
    column: $table.conceptMd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get useCaseMd => $composableBuilder(
    column: $table.useCaseMd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get walkthroughBlocksJson => $composableBuilder(
    column: $table.walkthroughBlocksJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estMinutes => $composableBuilder(
    column: $table.estMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$ModulesTableOrderingComposer get moduleId {
    final $$ModulesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.moduleId,
      referencedTable: $db.modules,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModulesTableOrderingComposer(
            $db: $db,
            $table: $db.modules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TopicsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TopicsTable> {
  $$TopicsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get conceptMd =>
      $composableBuilder(column: $table.conceptMd, builder: (column) => column);

  GeneratedColumn<String> get useCaseMd =>
      $composableBuilder(column: $table.useCaseMd, builder: (column) => column);

  GeneratedColumn<String> get walkthroughBlocksJson => $composableBuilder(
    column: $table.walkthroughBlocksJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estMinutes => $composableBuilder(
    column: $table.estMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  $$ModulesTableAnnotationComposer get moduleId {
    final $$ModulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.moduleId,
      referencedTable: $db.modules,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModulesTableAnnotationComposer(
            $db: $db,
            $table: $db.modules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> exercisesRefs<T extends Object>(
    Expression<T> Function($$ExercisesTableAnnotationComposer a) f,
  ) {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.topicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TopicsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TopicsTable,
          TopicRow,
          $$TopicsTableFilterComposer,
          $$TopicsTableOrderingComposer,
          $$TopicsTableAnnotationComposer,
          $$TopicsTableCreateCompanionBuilder,
          $$TopicsTableUpdateCompanionBuilder,
          (TopicRow, $$TopicsTableReferences),
          TopicRow,
          PrefetchHooks Function({bool moduleId, bool exercisesRefs})
        > {
  $$TopicsTableTableManager(_$AppDatabase db, $TopicsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TopicsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TopicsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TopicsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> moduleId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> conceptMd = const Value.absent(),
                Value<String> useCaseMd = const Value.absent(),
                Value<String> walkthroughBlocksJson = const Value.absent(),
                Value<int> estMinutes = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TopicsCompanion(
                id: id,
                moduleId: moduleId,
                sortOrder: sortOrder,
                title: title,
                conceptMd: conceptMd,
                useCaseMd: useCaseMd,
                walkthroughBlocksJson: walkthroughBlocksJson,
                estMinutes: estMinutes,
                tagsJson: tagsJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String moduleId,
                required int sortOrder,
                required String title,
                required String conceptMd,
                required String useCaseMd,
                required String walkthroughBlocksJson,
                Value<int> estMinutes = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TopicsCompanion.insert(
                id: id,
                moduleId: moduleId,
                sortOrder: sortOrder,
                title: title,
                conceptMd: conceptMd,
                useCaseMd: useCaseMd,
                walkthroughBlocksJson: walkthroughBlocksJson,
                estMinutes: estMinutes,
                tagsJson: tagsJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$TopicsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({moduleId = false, exercisesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (exercisesRefs) db.exercises],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (moduleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.moduleId,
                                referencedTable: $$TopicsTableReferences
                                    ._moduleIdTable(db),
                                referencedColumn: $$TopicsTableReferences
                                    ._moduleIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (exercisesRefs)
                    await $_getPrefetchedData<
                      TopicRow,
                      $TopicsTable,
                      ExerciseRow
                    >(
                      currentTable: table,
                      referencedTable: $$TopicsTableReferences
                          ._exercisesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TopicsTableReferences(db, table, p0).exercisesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.topicId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TopicsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TopicsTable,
      TopicRow,
      $$TopicsTableFilterComposer,
      $$TopicsTableOrderingComposer,
      $$TopicsTableAnnotationComposer,
      $$TopicsTableCreateCompanionBuilder,
      $$TopicsTableUpdateCompanionBuilder,
      (TopicRow, $$TopicsTableReferences),
      TopicRow,
      PrefetchHooks Function({bool moduleId, bool exercisesRefs})
    >;
typedef $$ExercisesTableCreateCompanionBuilder =
    ExercisesCompanion Function({
      required String id,
      required String topicId,
      required String kind,
      required String payloadJson,
      Value<int> difficulty,
      Value<String> tagsJson,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$ExercisesTableUpdateCompanionBuilder =
    ExercisesCompanion Function({
      Value<String> id,
      Value<String> topicId,
      Value<String> kind,
      Value<String> payloadJson,
      Value<int> difficulty,
      Value<String> tagsJson,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$ExercisesTableReferences
    extends BaseReferences<_$AppDatabase, $ExercisesTable, ExerciseRow> {
  $$ExercisesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TopicsTable _topicIdTable(_$AppDatabase db) => db.topics.createAlias(
    $_aliasNameGenerator(db.exercises.topicId, db.topics.id),
  );

  $$TopicsTableProcessedTableManager get topicId {
    final $_column = $_itemColumn<String>('topic_id')!;

    final manager = $$TopicsTableTableManager(
      $_db,
      $_db.topics,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_topicIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$TopicsTableFilterComposer get topicId {
    final $$TopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableFilterComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$TopicsTableOrderingComposer get topicId {
    final $$TopicsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableOrderingComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$TopicsTableAnnotationComposer get topicId {
    final $$TopicsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableAnnotationComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExercisesTable,
          ExerciseRow,
          $$ExercisesTableFilterComposer,
          $$ExercisesTableOrderingComposer,
          $$ExercisesTableAnnotationComposer,
          $$ExercisesTableCreateCompanionBuilder,
          $$ExercisesTableUpdateCompanionBuilder,
          (ExerciseRow, $$ExercisesTableReferences),
          ExerciseRow,
          PrefetchHooks Function({bool topicId})
        > {
  $$ExercisesTableTableManager(_$AppDatabase db, $ExercisesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> topicId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> difficulty = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisesCompanion(
                id: id,
                topicId: topicId,
                kind: kind,
                payloadJson: payloadJson,
                difficulty: difficulty,
                tagsJson: tagsJson,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String topicId,
                required String kind,
                required String payloadJson,
                Value<int> difficulty = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisesCompanion.insert(
                id: id,
                topicId: topicId,
                kind: kind,
                payloadJson: payloadJson,
                difficulty: difficulty,
                tagsJson: tagsJson,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({topicId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (topicId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.topicId,
                                referencedTable: $$ExercisesTableReferences
                                    ._topicIdTable(db),
                                referencedColumn: $$ExercisesTableReferences
                                    ._topicIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExercisesTable,
      ExerciseRow,
      $$ExercisesTableFilterComposer,
      $$ExercisesTableOrderingComposer,
      $$ExercisesTableAnnotationComposer,
      $$ExercisesTableCreateCompanionBuilder,
      $$ExercisesTableUpdateCompanionBuilder,
      (ExerciseRow, $$ExercisesTableReferences),
      ExerciseRow,
      PrefetchHooks Function({bool topicId})
    >;
typedef $$ExerciseAttemptsTableCreateCompanionBuilder =
    ExerciseAttemptsCompanion Function({
      required String id,
      required String exerciseId,
      required String topicId,
      required bool isCorrect,
      required int timeMs,
      required DateTime attemptedAt,
      Value<String?> response,
      Value<int> rowid,
    });
typedef $$ExerciseAttemptsTableUpdateCompanionBuilder =
    ExerciseAttemptsCompanion Function({
      Value<String> id,
      Value<String> exerciseId,
      Value<String> topicId,
      Value<bool> isCorrect,
      Value<int> timeMs,
      Value<DateTime> attemptedAt,
      Value<String?> response,
      Value<int> rowid,
    });

class $$ExerciseAttemptsTableFilterComposer
    extends Composer<_$AppDatabase, $ExerciseAttemptsTable> {
  $$ExerciseAttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topicId => $composableBuilder(
    column: $table.topicId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCorrect => $composableBuilder(
    column: $table.isCorrect,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timeMs => $composableBuilder(
    column: $table.timeMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get attemptedAt => $composableBuilder(
    column: $table.attemptedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get response => $composableBuilder(
    column: $table.response,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExerciseAttemptsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExerciseAttemptsTable> {
  $$ExerciseAttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topicId => $composableBuilder(
    column: $table.topicId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCorrect => $composableBuilder(
    column: $table.isCorrect,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timeMs => $composableBuilder(
    column: $table.timeMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get attemptedAt => $composableBuilder(
    column: $table.attemptedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get response => $composableBuilder(
    column: $table.response,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExerciseAttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExerciseAttemptsTable> {
  $$ExerciseAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get exerciseId => $composableBuilder(
    column: $table.exerciseId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get topicId =>
      $composableBuilder(column: $table.topicId, builder: (column) => column);

  GeneratedColumn<bool> get isCorrect =>
      $composableBuilder(column: $table.isCorrect, builder: (column) => column);

  GeneratedColumn<int> get timeMs =>
      $composableBuilder(column: $table.timeMs, builder: (column) => column);

  GeneratedColumn<DateTime> get attemptedAt => $composableBuilder(
    column: $table.attemptedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get response =>
      $composableBuilder(column: $table.response, builder: (column) => column);
}

class $$ExerciseAttemptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExerciseAttemptsTable,
          AttemptRow,
          $$ExerciseAttemptsTableFilterComposer,
          $$ExerciseAttemptsTableOrderingComposer,
          $$ExerciseAttemptsTableAnnotationComposer,
          $$ExerciseAttemptsTableCreateCompanionBuilder,
          $$ExerciseAttemptsTableUpdateCompanionBuilder,
          (
            AttemptRow,
            BaseReferences<_$AppDatabase, $ExerciseAttemptsTable, AttemptRow>,
          ),
          AttemptRow,
          PrefetchHooks Function()
        > {
  $$ExerciseAttemptsTableTableManager(
    _$AppDatabase db,
    $ExerciseAttemptsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExerciseAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExerciseAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExerciseAttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<String> topicId = const Value.absent(),
                Value<bool> isCorrect = const Value.absent(),
                Value<int> timeMs = const Value.absent(),
                Value<DateTime> attemptedAt = const Value.absent(),
                Value<String?> response = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExerciseAttemptsCompanion(
                id: id,
                exerciseId: exerciseId,
                topicId: topicId,
                isCorrect: isCorrect,
                timeMs: timeMs,
                attemptedAt: attemptedAt,
                response: response,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String exerciseId,
                required String topicId,
                required bool isCorrect,
                required int timeMs,
                required DateTime attemptedAt,
                Value<String?> response = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExerciseAttemptsCompanion.insert(
                id: id,
                exerciseId: exerciseId,
                topicId: topicId,
                isCorrect: isCorrect,
                timeMs: timeMs,
                attemptedAt: attemptedAt,
                response: response,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExerciseAttemptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExerciseAttemptsTable,
      AttemptRow,
      $$ExerciseAttemptsTableFilterComposer,
      $$ExerciseAttemptsTableOrderingComposer,
      $$ExerciseAttemptsTableAnnotationComposer,
      $$ExerciseAttemptsTableCreateCompanionBuilder,
      $$ExerciseAttemptsTableUpdateCompanionBuilder,
      (
        AttemptRow,
        BaseReferences<_$AppDatabase, $ExerciseAttemptsTable, AttemptRow>,
      ),
      AttemptRow,
      PrefetchHooks Function()
    >;
typedef $$UserProfileTTableCreateCompanionBuilder =
    UserProfileTCompanion Function({
      Value<String> id,
      Value<String?> displayName,
      Value<String> themePref,
      Value<int> dailyGoalLessons,
      Value<bool> sound,
      Value<bool> haptics,
      Value<DateTime?> createdAt,
      Value<DateTime?> seededAt,
      Value<String> selectedDomainSlugsJson,
      Value<String> skillLevelsJson,
      Value<int> totalXp,
      Value<int> currentStreak,
      Value<int> longestStreak,
      Value<DateTime?> lastActiveDate,
      Value<int> rowid,
    });
typedef $$UserProfileTTableUpdateCompanionBuilder =
    UserProfileTCompanion Function({
      Value<String> id,
      Value<String?> displayName,
      Value<String> themePref,
      Value<int> dailyGoalLessons,
      Value<bool> sound,
      Value<bool> haptics,
      Value<DateTime?> createdAt,
      Value<DateTime?> seededAt,
      Value<String> selectedDomainSlugsJson,
      Value<String> skillLevelsJson,
      Value<int> totalXp,
      Value<int> currentStreak,
      Value<int> longestStreak,
      Value<DateTime?> lastActiveDate,
      Value<int> rowid,
    });

class $$UserProfileTTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfileTTable> {
  $$UserProfileTTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themePref => $composableBuilder(
    column: $table.themePref,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyGoalLessons => $composableBuilder(
    column: $table.dailyGoalLessons,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sound => $composableBuilder(
    column: $table.sound,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get haptics => $composableBuilder(
    column: $table.haptics,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get seededAt => $composableBuilder(
    column: $table.seededAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get selectedDomainSlugsJson => $composableBuilder(
    column: $table.selectedDomainSlugsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skillLevelsJson => $composableBuilder(
    column: $table.skillLevelsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalXp => $composableBuilder(
    column: $table.totalXp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get longestStreak => $composableBuilder(
    column: $table.longestStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastActiveDate => $composableBuilder(
    column: $table.lastActiveDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfileTTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfileTTable> {
  $$UserProfileTTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themePref => $composableBuilder(
    column: $table.themePref,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyGoalLessons => $composableBuilder(
    column: $table.dailyGoalLessons,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sound => $composableBuilder(
    column: $table.sound,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get haptics => $composableBuilder(
    column: $table.haptics,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get seededAt => $composableBuilder(
    column: $table.seededAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get selectedDomainSlugsJson => $composableBuilder(
    column: $table.selectedDomainSlugsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skillLevelsJson => $composableBuilder(
    column: $table.skillLevelsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalXp => $composableBuilder(
    column: $table.totalXp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get longestStreak => $composableBuilder(
    column: $table.longestStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastActiveDate => $composableBuilder(
    column: $table.lastActiveDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfileTTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfileTTable> {
  $$UserProfileTTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themePref =>
      $composableBuilder(column: $table.themePref, builder: (column) => column);

  GeneratedColumn<int> get dailyGoalLessons => $composableBuilder(
    column: $table.dailyGoalLessons,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get sound =>
      $composableBuilder(column: $table.sound, builder: (column) => column);

  GeneratedColumn<bool> get haptics =>
      $composableBuilder(column: $table.haptics, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get seededAt =>
      $composableBuilder(column: $table.seededAt, builder: (column) => column);

  GeneratedColumn<String> get selectedDomainSlugsJson => $composableBuilder(
    column: $table.selectedDomainSlugsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get skillLevelsJson => $composableBuilder(
    column: $table.skillLevelsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalXp =>
      $composableBuilder(column: $table.totalXp, builder: (column) => column);

  GeneratedColumn<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => column,
  );

  GeneratedColumn<int> get longestStreak => $composableBuilder(
    column: $table.longestStreak,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastActiveDate => $composableBuilder(
    column: $table.lastActiveDate,
    builder: (column) => column,
  );
}

class $$UserProfileTTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfileTTable,
          ProfileRow,
          $$UserProfileTTableFilterComposer,
          $$UserProfileTTableOrderingComposer,
          $$UserProfileTTableAnnotationComposer,
          $$UserProfileTTableCreateCompanionBuilder,
          $$UserProfileTTableUpdateCompanionBuilder,
          (
            ProfileRow,
            BaseReferences<_$AppDatabase, $UserProfileTTable, ProfileRow>,
          ),
          ProfileRow,
          PrefetchHooks Function()
        > {
  $$UserProfileTTableTableManager(_$AppDatabase db, $UserProfileTTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfileTTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfileTTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfileTTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<String> themePref = const Value.absent(),
                Value<int> dailyGoalLessons = const Value.absent(),
                Value<bool> sound = const Value.absent(),
                Value<bool> haptics = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> seededAt = const Value.absent(),
                Value<String> selectedDomainSlugsJson = const Value.absent(),
                Value<String> skillLevelsJson = const Value.absent(),
                Value<int> totalXp = const Value.absent(),
                Value<int> currentStreak = const Value.absent(),
                Value<int> longestStreak = const Value.absent(),
                Value<DateTime?> lastActiveDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfileTCompanion(
                id: id,
                displayName: displayName,
                themePref: themePref,
                dailyGoalLessons: dailyGoalLessons,
                sound: sound,
                haptics: haptics,
                createdAt: createdAt,
                seededAt: seededAt,
                selectedDomainSlugsJson: selectedDomainSlugsJson,
                skillLevelsJson: skillLevelsJson,
                totalXp: totalXp,
                currentStreak: currentStreak,
                longestStreak: longestStreak,
                lastActiveDate: lastActiveDate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<String> themePref = const Value.absent(),
                Value<int> dailyGoalLessons = const Value.absent(),
                Value<bool> sound = const Value.absent(),
                Value<bool> haptics = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> seededAt = const Value.absent(),
                Value<String> selectedDomainSlugsJson = const Value.absent(),
                Value<String> skillLevelsJson = const Value.absent(),
                Value<int> totalXp = const Value.absent(),
                Value<int> currentStreak = const Value.absent(),
                Value<int> longestStreak = const Value.absent(),
                Value<DateTime?> lastActiveDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfileTCompanion.insert(
                id: id,
                displayName: displayName,
                themePref: themePref,
                dailyGoalLessons: dailyGoalLessons,
                sound: sound,
                haptics: haptics,
                createdAt: createdAt,
                seededAt: seededAt,
                selectedDomainSlugsJson: selectedDomainSlugsJson,
                skillLevelsJson: skillLevelsJson,
                totalXp: totalXp,
                currentStreak: currentStreak,
                longestStreak: longestStreak,
                lastActiveDate: lastActiveDate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfileTTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfileTTable,
      ProfileRow,
      $$UserProfileTTableFilterComposer,
      $$UserProfileTTableOrderingComposer,
      $$UserProfileTTableAnnotationComposer,
      $$UserProfileTTableCreateCompanionBuilder,
      $$UserProfileTTableUpdateCompanionBuilder,
      (
        ProfileRow,
        BaseReferences<_$AppDatabase, $UserProfileTTable, ProfileRow>,
      ),
      ProfileRow,
      PrefetchHooks Function()
    >;
typedef $$UserProgressTTableCreateCompanionBuilder =
    UserProgressTCompanion Function({
      required String topicId,
      Value<int> masteryLevel,
      Value<int> totalAttempts,
      Value<int> correctAttempts,
      Value<DateTime?> lastAttemptAt,
      Value<int> rowid,
    });
typedef $$UserProgressTTableUpdateCompanionBuilder =
    UserProgressTCompanion Function({
      Value<String> topicId,
      Value<int> masteryLevel,
      Value<int> totalAttempts,
      Value<int> correctAttempts,
      Value<DateTime?> lastAttemptAt,
      Value<int> rowid,
    });

class $$UserProgressTTableFilterComposer
    extends Composer<_$AppDatabase, $UserProgressTTable> {
  $$UserProgressTTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get topicId => $composableBuilder(
    column: $table.topicId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get masteryLevel => $composableBuilder(
    column: $table.masteryLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalAttempts => $composableBuilder(
    column: $table.totalAttempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get correctAttempts => $composableBuilder(
    column: $table.correctAttempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProgressTTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProgressTTable> {
  $$UserProgressTTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get topicId => $composableBuilder(
    column: $table.topicId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get masteryLevel => $composableBuilder(
    column: $table.masteryLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalAttempts => $composableBuilder(
    column: $table.totalAttempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get correctAttempts => $composableBuilder(
    column: $table.correctAttempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProgressTTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProgressTTable> {
  $$UserProgressTTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get topicId =>
      $composableBuilder(column: $table.topicId, builder: (column) => column);

  GeneratedColumn<int> get masteryLevel => $composableBuilder(
    column: $table.masteryLevel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalAttempts => $composableBuilder(
    column: $table.totalAttempts,
    builder: (column) => column,
  );

  GeneratedColumn<int> get correctAttempts => $composableBuilder(
    column: $table.correctAttempts,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => column,
  );
}

class $$UserProgressTTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProgressTTable,
          ProgressRow,
          $$UserProgressTTableFilterComposer,
          $$UserProgressTTableOrderingComposer,
          $$UserProgressTTableAnnotationComposer,
          $$UserProgressTTableCreateCompanionBuilder,
          $$UserProgressTTableUpdateCompanionBuilder,
          (
            ProgressRow,
            BaseReferences<_$AppDatabase, $UserProgressTTable, ProgressRow>,
          ),
          ProgressRow,
          PrefetchHooks Function()
        > {
  $$UserProgressTTableTableManager(_$AppDatabase db, $UserProgressTTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProgressTTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProgressTTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProgressTTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> topicId = const Value.absent(),
                Value<int> masteryLevel = const Value.absent(),
                Value<int> totalAttempts = const Value.absent(),
                Value<int> correctAttempts = const Value.absent(),
                Value<DateTime?> lastAttemptAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProgressTCompanion(
                topicId: topicId,
                masteryLevel: masteryLevel,
                totalAttempts: totalAttempts,
                correctAttempts: correctAttempts,
                lastAttemptAt: lastAttemptAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String topicId,
                Value<int> masteryLevel = const Value.absent(),
                Value<int> totalAttempts = const Value.absent(),
                Value<int> correctAttempts = const Value.absent(),
                Value<DateTime?> lastAttemptAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProgressTCompanion.insert(
                topicId: topicId,
                masteryLevel: masteryLevel,
                totalAttempts: totalAttempts,
                correctAttempts: correctAttempts,
                lastAttemptAt: lastAttemptAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProgressTTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProgressTTable,
      ProgressRow,
      $$UserProgressTTableFilterComposer,
      $$UserProgressTTableOrderingComposer,
      $$UserProgressTTableAnnotationComposer,
      $$UserProgressTTableCreateCompanionBuilder,
      $$UserProgressTTableUpdateCompanionBuilder,
      (
        ProgressRow,
        BaseReferences<_$AppDatabase, $UserProgressTTable, ProgressRow>,
      ),
      ProgressRow,
      PrefetchHooks Function()
    >;
typedef $$SrsScheduleTTableCreateCompanionBuilder =
    SrsScheduleTCompanion Function({
      required String topicId,
      Value<double> easiness,
      Value<int> intervalDays,
      Value<int> repetitions,
      Value<DateTime?> dueAt,
      Value<int> rowid,
    });
typedef $$SrsScheduleTTableUpdateCompanionBuilder =
    SrsScheduleTCompanion Function({
      Value<String> topicId,
      Value<double> easiness,
      Value<int> intervalDays,
      Value<int> repetitions,
      Value<DateTime?> dueAt,
      Value<int> rowid,
    });

class $$SrsScheduleTTableFilterComposer
    extends Composer<_$AppDatabase, $SrsScheduleTTable> {
  $$SrsScheduleTTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get topicId => $composableBuilder(
    column: $table.topicId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get easiness => $composableBuilder(
    column: $table.easiness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SrsScheduleTTableOrderingComposer
    extends Composer<_$AppDatabase, $SrsScheduleTTable> {
  $$SrsScheduleTTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get topicId => $composableBuilder(
    column: $table.topicId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get easiness => $composableBuilder(
    column: $table.easiness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SrsScheduleTTableAnnotationComposer
    extends Composer<_$AppDatabase, $SrsScheduleTTable> {
  $$SrsScheduleTTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get topicId =>
      $composableBuilder(column: $table.topicId, builder: (column) => column);

  GeneratedColumn<double> get easiness =>
      $composableBuilder(column: $table.easiness, builder: (column) => column);

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);
}

class $$SrsScheduleTTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SrsScheduleTTable,
          SrsRow,
          $$SrsScheduleTTableFilterComposer,
          $$SrsScheduleTTableOrderingComposer,
          $$SrsScheduleTTableAnnotationComposer,
          $$SrsScheduleTTableCreateCompanionBuilder,
          $$SrsScheduleTTableUpdateCompanionBuilder,
          (SrsRow, BaseReferences<_$AppDatabase, $SrsScheduleTTable, SrsRow>),
          SrsRow,
          PrefetchHooks Function()
        > {
  $$SrsScheduleTTableTableManager(_$AppDatabase db, $SrsScheduleTTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SrsScheduleTTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SrsScheduleTTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SrsScheduleTTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> topicId = const Value.absent(),
                Value<double> easiness = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<int> repetitions = const Value.absent(),
                Value<DateTime?> dueAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SrsScheduleTCompanion(
                topicId: topicId,
                easiness: easiness,
                intervalDays: intervalDays,
                repetitions: repetitions,
                dueAt: dueAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String topicId,
                Value<double> easiness = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<int> repetitions = const Value.absent(),
                Value<DateTime?> dueAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SrsScheduleTCompanion.insert(
                topicId: topicId,
                easiness: easiness,
                intervalDays: intervalDays,
                repetitions: repetitions,
                dueAt: dueAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SrsScheduleTTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SrsScheduleTTable,
      SrsRow,
      $$SrsScheduleTTableFilterComposer,
      $$SrsScheduleTTableOrderingComposer,
      $$SrsScheduleTTableAnnotationComposer,
      $$SrsScheduleTTableCreateCompanionBuilder,
      $$SrsScheduleTTableUpdateCompanionBuilder,
      (SrsRow, BaseReferences<_$AppDatabase, $SrsScheduleTTable, SrsRow>),
      SrsRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DomainsTableTableManager get domains =>
      $$DomainsTableTableManager(_db, _db.domains);
  $$ModulesTableTableManager get modules =>
      $$ModulesTableTableManager(_db, _db.modules);
  $$TopicsTableTableManager get topics =>
      $$TopicsTableTableManager(_db, _db.topics);
  $$ExercisesTableTableManager get exercises =>
      $$ExercisesTableTableManager(_db, _db.exercises);
  $$ExerciseAttemptsTableTableManager get exerciseAttempts =>
      $$ExerciseAttemptsTableTableManager(_db, _db.exerciseAttempts);
  $$UserProfileTTableTableManager get userProfileT =>
      $$UserProfileTTableTableManager(_db, _db.userProfileT);
  $$UserProgressTTableTableManager get userProgressT =>
      $$UserProgressTTableTableManager(_db, _db.userProgressT);
  $$SrsScheduleTTableTableManager get srsScheduleT =>
      $$SrsScheduleTTableTableManager(_db, _db.srsScheduleT);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$appDatabaseHash() => r'8c7fb583737b35e44dd8ca0588453404ef77bcc3';

/// See also [appDatabase].
@ProviderFor(appDatabase)
final appDatabaseProvider = Provider<AppDatabase>.internal(
  appDatabase,
  name: r'appDatabaseProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$appDatabaseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AppDatabaseRef = ProviderRef<AppDatabase>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
