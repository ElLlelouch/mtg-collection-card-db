// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_database.dart';

// ignore_for_file: type=lint
class DbMeta extends Table with TableInfo<DbMeta, DbMetaEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  DbMeta(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'db_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<DbMetaEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  DbMetaEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DbMetaEntry(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  DbMeta createAlias(String alias) {
    return DbMeta(attachedDatabase, alias);
  }

  @override
  bool get withoutRowId => true;
  @override
  bool get dontWriteConstraints => true;
}

class DbMetaEntry extends DataClass implements Insertable<DbMetaEntry> {
  final String key;
  final String value;
  const DbMetaEntry({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  DbMetaCompanion toCompanion(bool nullToAbsent) {
    return DbMetaCompanion(key: Value(key), value: Value(value));
  }

  factory DbMetaEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DbMetaEntry(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  DbMetaEntry copyWith({String? key, String? value}) =>
      DbMetaEntry(key: key ?? this.key, value: value ?? this.value);
  DbMetaEntry copyWithCompanion(DbMetaCompanion data) {
    return DbMetaEntry(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DbMetaEntry(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DbMetaEntry &&
          other.key == this.key &&
          other.value == this.value);
}

class DbMetaCompanion extends UpdateCompanion<DbMetaEntry> {
  final Value<String> key;
  final Value<String> value;
  const DbMetaCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
  });
  DbMetaCompanion.insert({required String key, required String value})
    : key = Value(key),
      value = Value(value);
  static Insertable<DbMetaEntry> custom({
    Expression<String>? key,
    Expression<String>? value,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
    });
  }

  DbMetaCompanion copyWith({Value<String>? key, Value<String>? value}) {
    return DbMetaCompanion(key: key ?? this.key, value: value ?? this.value);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DbMetaCompanion(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }
}

class Sets extends Table with TableInfo<Sets, CardSet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Sets(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _setTypeMeta = const VerificationMeta(
    'setType',
  );
  late final GeneratedColumn<String> setType = GeneratedColumn<String>(
    'set_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _releasedAtMeta = const VerificationMeta(
    'releasedAt',
  );
  late final GeneratedColumn<String> releasedAt = GeneratedColumn<String>(
    'released_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [code, name, setType, releasedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sets';
  @override
  VerificationContext validateIntegrity(
    Insertable<CardSet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('set_type')) {
      context.handle(
        _setTypeMeta,
        setType.isAcceptableOrUnknown(data['set_type']!, _setTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_setTypeMeta);
    }
    if (data.containsKey('released_at')) {
      context.handle(
        _releasedAtMeta,
        releasedAt.isAcceptableOrUnknown(data['released_at']!, _releasedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {code};
  @override
  CardSet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CardSet(
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      setType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_type'],
      )!,
      releasedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}released_at'],
      ),
    );
  }

  @override
  Sets createAlias(String alias) {
    return Sets(attachedDatabase, alias);
  }

  @override
  bool get withoutRowId => true;
  @override
  bool get dontWriteConstraints => true;
}

class CardSet extends DataClass implements Insertable<CardSet> {
  final String code;
  final String name;
  final String setType;
  final String? releasedAt;
  const CardSet({
    required this.code,
    required this.name,
    required this.setType,
    this.releasedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['set_type'] = Variable<String>(setType);
    if (!nullToAbsent || releasedAt != null) {
      map['released_at'] = Variable<String>(releasedAt);
    }
    return map;
  }

  SetsCompanion toCompanion(bool nullToAbsent) {
    return SetsCompanion(
      code: Value(code),
      name: Value(name),
      setType: Value(setType),
      releasedAt: releasedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(releasedAt),
    );
  }

  factory CardSet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CardSet(
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      setType: serializer.fromJson<String>(json['set_type']),
      releasedAt: serializer.fromJson<String?>(json['released_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'set_type': serializer.toJson<String>(setType),
      'released_at': serializer.toJson<String?>(releasedAt),
    };
  }

  CardSet copyWith({
    String? code,
    String? name,
    String? setType,
    Value<String?> releasedAt = const Value.absent(),
  }) => CardSet(
    code: code ?? this.code,
    name: name ?? this.name,
    setType: setType ?? this.setType,
    releasedAt: releasedAt.present ? releasedAt.value : this.releasedAt,
  );
  CardSet copyWithCompanion(SetsCompanion data) {
    return CardSet(
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      setType: data.setType.present ? data.setType.value : this.setType,
      releasedAt: data.releasedAt.present
          ? data.releasedAt.value
          : this.releasedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CardSet(')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('setType: $setType, ')
          ..write('releasedAt: $releasedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(code, name, setType, releasedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CardSet &&
          other.code == this.code &&
          other.name == this.name &&
          other.setType == this.setType &&
          other.releasedAt == this.releasedAt);
}

class SetsCompanion extends UpdateCompanion<CardSet> {
  final Value<String> code;
  final Value<String> name;
  final Value<String> setType;
  final Value<String?> releasedAt;
  const SetsCompanion({
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.setType = const Value.absent(),
    this.releasedAt = const Value.absent(),
  });
  SetsCompanion.insert({
    required String code,
    required String name,
    required String setType,
    this.releasedAt = const Value.absent(),
  }) : code = Value(code),
       name = Value(name),
       setType = Value(setType);
  static Insertable<CardSet> custom({
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? setType,
    Expression<String>? releasedAt,
  }) {
    return RawValuesInsertable({
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (setType != null) 'set_type': setType,
      if (releasedAt != null) 'released_at': releasedAt,
    });
  }

  SetsCompanion copyWith({
    Value<String>? code,
    Value<String>? name,
    Value<String>? setType,
    Value<String?>? releasedAt,
  }) {
    return SetsCompanion(
      code: code ?? this.code,
      name: name ?? this.name,
      setType: setType ?? this.setType,
      releasedAt: releasedAt ?? this.releasedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (setType.present) {
      map['set_type'] = Variable<String>(setType.value);
    }
    if (releasedAt.present) {
      map['released_at'] = Variable<String>(releasedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SetsCompanion(')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('setType: $setType, ')
          ..write('releasedAt: $releasedAt')
          ..write(')'))
        .toString();
  }
}

class OracleCards extends Table with TableInfo<OracleCards, OracleCard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  OracleCards(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _oracleIdMeta = const VerificationMeta(
    'oracleId',
  );
  late final GeneratedColumn<String> oracleId = GeneratedColumn<String>(
    'oracle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL UNIQUE',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _layoutMeta = const VerificationMeta('layout');
  late final GeneratedColumn<String> layout = GeneratedColumn<String>(
    'layout',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _manaCostMeta = const VerificationMeta(
    'manaCost',
  );
  late final GeneratedColumn<String> manaCost = GeneratedColumn<String>(
    'mana_cost',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _cmcMeta = const VerificationMeta('cmc');
  late final GeneratedColumn<double> cmc = GeneratedColumn<double>(
    'cmc',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _typeLineMeta = const VerificationMeta(
    'typeLine',
  );
  late final GeneratedColumn<String> typeLine = GeneratedColumn<String>(
    'type_line',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _oracleTextMeta = const VerificationMeta(
    'oracleText',
  );
  late final GeneratedColumn<String> oracleText = GeneratedColumn<String>(
    'oracle_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _colorsMeta = const VerificationMeta('colors');
  late final GeneratedColumn<int> colors = GeneratedColumn<int>(
    'colors',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _colorIdentityMeta = const VerificationMeta(
    'colorIdentity',
  );
  late final GeneratedColumn<int> colorIdentity = GeneratedColumn<int>(
    'color_identity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _keywordsMeta = const VerificationMeta(
    'keywords',
  );
  late final GeneratedColumn<String> keywords = GeneratedColumn<String>(
    'keywords',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _legalitiesMeta = const VerificationMeta(
    'legalities',
  );
  late final GeneratedColumn<String> legalities = GeneratedColumn<String>(
    'legalities',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _powerMeta = const VerificationMeta('power');
  late final GeneratedColumn<String> power = GeneratedColumn<String>(
    'power',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _toughnessMeta = const VerificationMeta(
    'toughness',
  );
  late final GeneratedColumn<String> toughness = GeneratedColumn<String>(
    'toughness',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _loyaltyMeta = const VerificationMeta(
    'loyalty',
  );
  late final GeneratedColumn<String> loyalty = GeneratedColumn<String>(
    'loyalty',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _defenseMeta = const VerificationMeta(
    'defense',
  );
  late final GeneratedColumn<String> defense = GeneratedColumn<String>(
    'defense',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _facesMeta = const VerificationMeta('faces');
  late final GeneratedColumn<String> faces = GeneratedColumn<String>(
    'faces',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isExtraMeta = const VerificationMeta(
    'isExtra',
  );
  late final GeneratedColumn<bool> isExtra = GeneratedColumn<bool>(
    'is_extra',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _reservedMeta = const VerificationMeta(
    'reserved',
  );
  late final GeneratedColumn<bool> reserved = GeneratedColumn<bool>(
    'reserved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _gameChangerMeta = const VerificationMeta(
    'gameChanger',
  );
  late final GeneratedColumn<bool> gameChanger = GeneratedColumn<bool>(
    'game_changer',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    oracleId,
    name,
    layout,
    manaCost,
    cmc,
    typeLine,
    oracleText,
    colors,
    colorIdentity,
    keywords,
    legalities,
    power,
    toughness,
    loyalty,
    defense,
    faces,
    isExtra,
    reserved,
    gameChanger,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'oracle_cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<OracleCard> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('oracle_id')) {
      context.handle(
        _oracleIdMeta,
        oracleId.isAcceptableOrUnknown(data['oracle_id']!, _oracleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_oracleIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('layout')) {
      context.handle(
        _layoutMeta,
        layout.isAcceptableOrUnknown(data['layout']!, _layoutMeta),
      );
    } else if (isInserting) {
      context.missing(_layoutMeta);
    }
    if (data.containsKey('mana_cost')) {
      context.handle(
        _manaCostMeta,
        manaCost.isAcceptableOrUnknown(data['mana_cost']!, _manaCostMeta),
      );
    }
    if (data.containsKey('cmc')) {
      context.handle(
        _cmcMeta,
        cmc.isAcceptableOrUnknown(data['cmc']!, _cmcMeta),
      );
    } else if (isInserting) {
      context.missing(_cmcMeta);
    }
    if (data.containsKey('type_line')) {
      context.handle(
        _typeLineMeta,
        typeLine.isAcceptableOrUnknown(data['type_line']!, _typeLineMeta),
      );
    } else if (isInserting) {
      context.missing(_typeLineMeta);
    }
    if (data.containsKey('oracle_text')) {
      context.handle(
        _oracleTextMeta,
        oracleText.isAcceptableOrUnknown(data['oracle_text']!, _oracleTextMeta),
      );
    }
    if (data.containsKey('colors')) {
      context.handle(
        _colorsMeta,
        colors.isAcceptableOrUnknown(data['colors']!, _colorsMeta),
      );
    } else if (isInserting) {
      context.missing(_colorsMeta);
    }
    if (data.containsKey('color_identity')) {
      context.handle(
        _colorIdentityMeta,
        colorIdentity.isAcceptableOrUnknown(
          data['color_identity']!,
          _colorIdentityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_colorIdentityMeta);
    }
    if (data.containsKey('keywords')) {
      context.handle(
        _keywordsMeta,
        keywords.isAcceptableOrUnknown(data['keywords']!, _keywordsMeta),
      );
    } else if (isInserting) {
      context.missing(_keywordsMeta);
    }
    if (data.containsKey('legalities')) {
      context.handle(
        _legalitiesMeta,
        legalities.isAcceptableOrUnknown(data['legalities']!, _legalitiesMeta),
      );
    } else if (isInserting) {
      context.missing(_legalitiesMeta);
    }
    if (data.containsKey('power')) {
      context.handle(
        _powerMeta,
        power.isAcceptableOrUnknown(data['power']!, _powerMeta),
      );
    }
    if (data.containsKey('toughness')) {
      context.handle(
        _toughnessMeta,
        toughness.isAcceptableOrUnknown(data['toughness']!, _toughnessMeta),
      );
    }
    if (data.containsKey('loyalty')) {
      context.handle(
        _loyaltyMeta,
        loyalty.isAcceptableOrUnknown(data['loyalty']!, _loyaltyMeta),
      );
    }
    if (data.containsKey('defense')) {
      context.handle(
        _defenseMeta,
        defense.isAcceptableOrUnknown(data['defense']!, _defenseMeta),
      );
    }
    if (data.containsKey('faces')) {
      context.handle(
        _facesMeta,
        faces.isAcceptableOrUnknown(data['faces']!, _facesMeta),
      );
    }
    if (data.containsKey('is_extra')) {
      context.handle(
        _isExtraMeta,
        isExtra.isAcceptableOrUnknown(data['is_extra']!, _isExtraMeta),
      );
    } else if (isInserting) {
      context.missing(_isExtraMeta);
    }
    if (data.containsKey('reserved')) {
      context.handle(
        _reservedMeta,
        reserved.isAcceptableOrUnknown(data['reserved']!, _reservedMeta),
      );
    } else if (isInserting) {
      context.missing(_reservedMeta);
    }
    if (data.containsKey('game_changer')) {
      context.handle(
        _gameChangerMeta,
        gameChanger.isAcceptableOrUnknown(
          data['game_changer']!,
          _gameChangerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameChangerMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OracleCard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OracleCard(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      oracleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oracle_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      layout: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}layout'],
      )!,
      manaCost: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mana_cost'],
      ),
      cmc: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cmc'],
      )!,
      typeLine: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_line'],
      )!,
      oracleText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oracle_text'],
      ),
      colors: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}colors'],
      )!,
      colorIdentity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_identity'],
      )!,
      keywords: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keywords'],
      )!,
      legalities: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}legalities'],
      )!,
      power: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}power'],
      ),
      toughness: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}toughness'],
      ),
      loyalty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}loyalty'],
      ),
      defense: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}defense'],
      ),
      faces: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}faces'],
      ),
      isExtra: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_extra'],
      )!,
      reserved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reserved'],
      )!,
      gameChanger: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}game_changer'],
      )!,
    );
  }

  @override
  OracleCards createAlias(String alias) {
    return OracleCards(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class OracleCard extends DataClass implements Insertable<OracleCard> {
  final int id;
  final String oracleId;
  final String name;
  final String layout;
  final String? manaCost;
  final double cmc;
  final String typeLine;
  final String? oracleText;
  final int colors;
  final int colorIdentity;
  final String keywords;
  final String legalities;
  final String? power;
  final String? toughness;
  final String? loyalty;
  final String? defense;
  final String? faces;
  final bool isExtra;
  final bool reserved;
  final bool gameChanger;
  const OracleCard({
    required this.id,
    required this.oracleId,
    required this.name,
    required this.layout,
    this.manaCost,
    required this.cmc,
    required this.typeLine,
    this.oracleText,
    required this.colors,
    required this.colorIdentity,
    required this.keywords,
    required this.legalities,
    this.power,
    this.toughness,
    this.loyalty,
    this.defense,
    this.faces,
    required this.isExtra,
    required this.reserved,
    required this.gameChanger,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['oracle_id'] = Variable<String>(oracleId);
    map['name'] = Variable<String>(name);
    map['layout'] = Variable<String>(layout);
    if (!nullToAbsent || manaCost != null) {
      map['mana_cost'] = Variable<String>(manaCost);
    }
    map['cmc'] = Variable<double>(cmc);
    map['type_line'] = Variable<String>(typeLine);
    if (!nullToAbsent || oracleText != null) {
      map['oracle_text'] = Variable<String>(oracleText);
    }
    map['colors'] = Variable<int>(colors);
    map['color_identity'] = Variable<int>(colorIdentity);
    map['keywords'] = Variable<String>(keywords);
    map['legalities'] = Variable<String>(legalities);
    if (!nullToAbsent || power != null) {
      map['power'] = Variable<String>(power);
    }
    if (!nullToAbsent || toughness != null) {
      map['toughness'] = Variable<String>(toughness);
    }
    if (!nullToAbsent || loyalty != null) {
      map['loyalty'] = Variable<String>(loyalty);
    }
    if (!nullToAbsent || defense != null) {
      map['defense'] = Variable<String>(defense);
    }
    if (!nullToAbsent || faces != null) {
      map['faces'] = Variable<String>(faces);
    }
    map['is_extra'] = Variable<bool>(isExtra);
    map['reserved'] = Variable<bool>(reserved);
    map['game_changer'] = Variable<bool>(gameChanger);
    return map;
  }

  OracleCardsCompanion toCompanion(bool nullToAbsent) {
    return OracleCardsCompanion(
      id: Value(id),
      oracleId: Value(oracleId),
      name: Value(name),
      layout: Value(layout),
      manaCost: manaCost == null && nullToAbsent
          ? const Value.absent()
          : Value(manaCost),
      cmc: Value(cmc),
      typeLine: Value(typeLine),
      oracleText: oracleText == null && nullToAbsent
          ? const Value.absent()
          : Value(oracleText),
      colors: Value(colors),
      colorIdentity: Value(colorIdentity),
      keywords: Value(keywords),
      legalities: Value(legalities),
      power: power == null && nullToAbsent
          ? const Value.absent()
          : Value(power),
      toughness: toughness == null && nullToAbsent
          ? const Value.absent()
          : Value(toughness),
      loyalty: loyalty == null && nullToAbsent
          ? const Value.absent()
          : Value(loyalty),
      defense: defense == null && nullToAbsent
          ? const Value.absent()
          : Value(defense),
      faces: faces == null && nullToAbsent
          ? const Value.absent()
          : Value(faces),
      isExtra: Value(isExtra),
      reserved: Value(reserved),
      gameChanger: Value(gameChanger),
    );
  }

  factory OracleCard.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OracleCard(
      id: serializer.fromJson<int>(json['id']),
      oracleId: serializer.fromJson<String>(json['oracle_id']),
      name: serializer.fromJson<String>(json['name']),
      layout: serializer.fromJson<String>(json['layout']),
      manaCost: serializer.fromJson<String?>(json['mana_cost']),
      cmc: serializer.fromJson<double>(json['cmc']),
      typeLine: serializer.fromJson<String>(json['type_line']),
      oracleText: serializer.fromJson<String?>(json['oracle_text']),
      colors: serializer.fromJson<int>(json['colors']),
      colorIdentity: serializer.fromJson<int>(json['color_identity']),
      keywords: serializer.fromJson<String>(json['keywords']),
      legalities: serializer.fromJson<String>(json['legalities']),
      power: serializer.fromJson<String?>(json['power']),
      toughness: serializer.fromJson<String?>(json['toughness']),
      loyalty: serializer.fromJson<String?>(json['loyalty']),
      defense: serializer.fromJson<String?>(json['defense']),
      faces: serializer.fromJson<String?>(json['faces']),
      isExtra: serializer.fromJson<bool>(json['is_extra']),
      reserved: serializer.fromJson<bool>(json['reserved']),
      gameChanger: serializer.fromJson<bool>(json['game_changer']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'oracle_id': serializer.toJson<String>(oracleId),
      'name': serializer.toJson<String>(name),
      'layout': serializer.toJson<String>(layout),
      'mana_cost': serializer.toJson<String?>(manaCost),
      'cmc': serializer.toJson<double>(cmc),
      'type_line': serializer.toJson<String>(typeLine),
      'oracle_text': serializer.toJson<String?>(oracleText),
      'colors': serializer.toJson<int>(colors),
      'color_identity': serializer.toJson<int>(colorIdentity),
      'keywords': serializer.toJson<String>(keywords),
      'legalities': serializer.toJson<String>(legalities),
      'power': serializer.toJson<String?>(power),
      'toughness': serializer.toJson<String?>(toughness),
      'loyalty': serializer.toJson<String?>(loyalty),
      'defense': serializer.toJson<String?>(defense),
      'faces': serializer.toJson<String?>(faces),
      'is_extra': serializer.toJson<bool>(isExtra),
      'reserved': serializer.toJson<bool>(reserved),
      'game_changer': serializer.toJson<bool>(gameChanger),
    };
  }

  OracleCard copyWith({
    int? id,
    String? oracleId,
    String? name,
    String? layout,
    Value<String?> manaCost = const Value.absent(),
    double? cmc,
    String? typeLine,
    Value<String?> oracleText = const Value.absent(),
    int? colors,
    int? colorIdentity,
    String? keywords,
    String? legalities,
    Value<String?> power = const Value.absent(),
    Value<String?> toughness = const Value.absent(),
    Value<String?> loyalty = const Value.absent(),
    Value<String?> defense = const Value.absent(),
    Value<String?> faces = const Value.absent(),
    bool? isExtra,
    bool? reserved,
    bool? gameChanger,
  }) => OracleCard(
    id: id ?? this.id,
    oracleId: oracleId ?? this.oracleId,
    name: name ?? this.name,
    layout: layout ?? this.layout,
    manaCost: manaCost.present ? manaCost.value : this.manaCost,
    cmc: cmc ?? this.cmc,
    typeLine: typeLine ?? this.typeLine,
    oracleText: oracleText.present ? oracleText.value : this.oracleText,
    colors: colors ?? this.colors,
    colorIdentity: colorIdentity ?? this.colorIdentity,
    keywords: keywords ?? this.keywords,
    legalities: legalities ?? this.legalities,
    power: power.present ? power.value : this.power,
    toughness: toughness.present ? toughness.value : this.toughness,
    loyalty: loyalty.present ? loyalty.value : this.loyalty,
    defense: defense.present ? defense.value : this.defense,
    faces: faces.present ? faces.value : this.faces,
    isExtra: isExtra ?? this.isExtra,
    reserved: reserved ?? this.reserved,
    gameChanger: gameChanger ?? this.gameChanger,
  );
  OracleCard copyWithCompanion(OracleCardsCompanion data) {
    return OracleCard(
      id: data.id.present ? data.id.value : this.id,
      oracleId: data.oracleId.present ? data.oracleId.value : this.oracleId,
      name: data.name.present ? data.name.value : this.name,
      layout: data.layout.present ? data.layout.value : this.layout,
      manaCost: data.manaCost.present ? data.manaCost.value : this.manaCost,
      cmc: data.cmc.present ? data.cmc.value : this.cmc,
      typeLine: data.typeLine.present ? data.typeLine.value : this.typeLine,
      oracleText: data.oracleText.present
          ? data.oracleText.value
          : this.oracleText,
      colors: data.colors.present ? data.colors.value : this.colors,
      colorIdentity: data.colorIdentity.present
          ? data.colorIdentity.value
          : this.colorIdentity,
      keywords: data.keywords.present ? data.keywords.value : this.keywords,
      legalities: data.legalities.present
          ? data.legalities.value
          : this.legalities,
      power: data.power.present ? data.power.value : this.power,
      toughness: data.toughness.present ? data.toughness.value : this.toughness,
      loyalty: data.loyalty.present ? data.loyalty.value : this.loyalty,
      defense: data.defense.present ? data.defense.value : this.defense,
      faces: data.faces.present ? data.faces.value : this.faces,
      isExtra: data.isExtra.present ? data.isExtra.value : this.isExtra,
      reserved: data.reserved.present ? data.reserved.value : this.reserved,
      gameChanger: data.gameChanger.present
          ? data.gameChanger.value
          : this.gameChanger,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OracleCard(')
          ..write('id: $id, ')
          ..write('oracleId: $oracleId, ')
          ..write('name: $name, ')
          ..write('layout: $layout, ')
          ..write('manaCost: $manaCost, ')
          ..write('cmc: $cmc, ')
          ..write('typeLine: $typeLine, ')
          ..write('oracleText: $oracleText, ')
          ..write('colors: $colors, ')
          ..write('colorIdentity: $colorIdentity, ')
          ..write('keywords: $keywords, ')
          ..write('legalities: $legalities, ')
          ..write('power: $power, ')
          ..write('toughness: $toughness, ')
          ..write('loyalty: $loyalty, ')
          ..write('defense: $defense, ')
          ..write('faces: $faces, ')
          ..write('isExtra: $isExtra, ')
          ..write('reserved: $reserved, ')
          ..write('gameChanger: $gameChanger')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    oracleId,
    name,
    layout,
    manaCost,
    cmc,
    typeLine,
    oracleText,
    colors,
    colorIdentity,
    keywords,
    legalities,
    power,
    toughness,
    loyalty,
    defense,
    faces,
    isExtra,
    reserved,
    gameChanger,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OracleCard &&
          other.id == this.id &&
          other.oracleId == this.oracleId &&
          other.name == this.name &&
          other.layout == this.layout &&
          other.manaCost == this.manaCost &&
          other.cmc == this.cmc &&
          other.typeLine == this.typeLine &&
          other.oracleText == this.oracleText &&
          other.colors == this.colors &&
          other.colorIdentity == this.colorIdentity &&
          other.keywords == this.keywords &&
          other.legalities == this.legalities &&
          other.power == this.power &&
          other.toughness == this.toughness &&
          other.loyalty == this.loyalty &&
          other.defense == this.defense &&
          other.faces == this.faces &&
          other.isExtra == this.isExtra &&
          other.reserved == this.reserved &&
          other.gameChanger == this.gameChanger);
}

class OracleCardsCompanion extends UpdateCompanion<OracleCard> {
  final Value<int> id;
  final Value<String> oracleId;
  final Value<String> name;
  final Value<String> layout;
  final Value<String?> manaCost;
  final Value<double> cmc;
  final Value<String> typeLine;
  final Value<String?> oracleText;
  final Value<int> colors;
  final Value<int> colorIdentity;
  final Value<String> keywords;
  final Value<String> legalities;
  final Value<String?> power;
  final Value<String?> toughness;
  final Value<String?> loyalty;
  final Value<String?> defense;
  final Value<String?> faces;
  final Value<bool> isExtra;
  final Value<bool> reserved;
  final Value<bool> gameChanger;
  const OracleCardsCompanion({
    this.id = const Value.absent(),
    this.oracleId = const Value.absent(),
    this.name = const Value.absent(),
    this.layout = const Value.absent(),
    this.manaCost = const Value.absent(),
    this.cmc = const Value.absent(),
    this.typeLine = const Value.absent(),
    this.oracleText = const Value.absent(),
    this.colors = const Value.absent(),
    this.colorIdentity = const Value.absent(),
    this.keywords = const Value.absent(),
    this.legalities = const Value.absent(),
    this.power = const Value.absent(),
    this.toughness = const Value.absent(),
    this.loyalty = const Value.absent(),
    this.defense = const Value.absent(),
    this.faces = const Value.absent(),
    this.isExtra = const Value.absent(),
    this.reserved = const Value.absent(),
    this.gameChanger = const Value.absent(),
  });
  OracleCardsCompanion.insert({
    this.id = const Value.absent(),
    required String oracleId,
    required String name,
    required String layout,
    this.manaCost = const Value.absent(),
    required double cmc,
    required String typeLine,
    this.oracleText = const Value.absent(),
    required int colors,
    required int colorIdentity,
    required String keywords,
    required String legalities,
    this.power = const Value.absent(),
    this.toughness = const Value.absent(),
    this.loyalty = const Value.absent(),
    this.defense = const Value.absent(),
    this.faces = const Value.absent(),
    required bool isExtra,
    required bool reserved,
    required bool gameChanger,
  }) : oracleId = Value(oracleId),
       name = Value(name),
       layout = Value(layout),
       cmc = Value(cmc),
       typeLine = Value(typeLine),
       colors = Value(colors),
       colorIdentity = Value(colorIdentity),
       keywords = Value(keywords),
       legalities = Value(legalities),
       isExtra = Value(isExtra),
       reserved = Value(reserved),
       gameChanger = Value(gameChanger);
  static Insertable<OracleCard> custom({
    Expression<int>? id,
    Expression<String>? oracleId,
    Expression<String>? name,
    Expression<String>? layout,
    Expression<String>? manaCost,
    Expression<double>? cmc,
    Expression<String>? typeLine,
    Expression<String>? oracleText,
    Expression<int>? colors,
    Expression<int>? colorIdentity,
    Expression<String>? keywords,
    Expression<String>? legalities,
    Expression<String>? power,
    Expression<String>? toughness,
    Expression<String>? loyalty,
    Expression<String>? defense,
    Expression<String>? faces,
    Expression<bool>? isExtra,
    Expression<bool>? reserved,
    Expression<bool>? gameChanger,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (oracleId != null) 'oracle_id': oracleId,
      if (name != null) 'name': name,
      if (layout != null) 'layout': layout,
      if (manaCost != null) 'mana_cost': manaCost,
      if (cmc != null) 'cmc': cmc,
      if (typeLine != null) 'type_line': typeLine,
      if (oracleText != null) 'oracle_text': oracleText,
      if (colors != null) 'colors': colors,
      if (colorIdentity != null) 'color_identity': colorIdentity,
      if (keywords != null) 'keywords': keywords,
      if (legalities != null) 'legalities': legalities,
      if (power != null) 'power': power,
      if (toughness != null) 'toughness': toughness,
      if (loyalty != null) 'loyalty': loyalty,
      if (defense != null) 'defense': defense,
      if (faces != null) 'faces': faces,
      if (isExtra != null) 'is_extra': isExtra,
      if (reserved != null) 'reserved': reserved,
      if (gameChanger != null) 'game_changer': gameChanger,
    });
  }

  OracleCardsCompanion copyWith({
    Value<int>? id,
    Value<String>? oracleId,
    Value<String>? name,
    Value<String>? layout,
    Value<String?>? manaCost,
    Value<double>? cmc,
    Value<String>? typeLine,
    Value<String?>? oracleText,
    Value<int>? colors,
    Value<int>? colorIdentity,
    Value<String>? keywords,
    Value<String>? legalities,
    Value<String?>? power,
    Value<String?>? toughness,
    Value<String?>? loyalty,
    Value<String?>? defense,
    Value<String?>? faces,
    Value<bool>? isExtra,
    Value<bool>? reserved,
    Value<bool>? gameChanger,
  }) {
    return OracleCardsCompanion(
      id: id ?? this.id,
      oracleId: oracleId ?? this.oracleId,
      name: name ?? this.name,
      layout: layout ?? this.layout,
      manaCost: manaCost ?? this.manaCost,
      cmc: cmc ?? this.cmc,
      typeLine: typeLine ?? this.typeLine,
      oracleText: oracleText ?? this.oracleText,
      colors: colors ?? this.colors,
      colorIdentity: colorIdentity ?? this.colorIdentity,
      keywords: keywords ?? this.keywords,
      legalities: legalities ?? this.legalities,
      power: power ?? this.power,
      toughness: toughness ?? this.toughness,
      loyalty: loyalty ?? this.loyalty,
      defense: defense ?? this.defense,
      faces: faces ?? this.faces,
      isExtra: isExtra ?? this.isExtra,
      reserved: reserved ?? this.reserved,
      gameChanger: gameChanger ?? this.gameChanger,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (oracleId.present) {
      map['oracle_id'] = Variable<String>(oracleId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (layout.present) {
      map['layout'] = Variable<String>(layout.value);
    }
    if (manaCost.present) {
      map['mana_cost'] = Variable<String>(manaCost.value);
    }
    if (cmc.present) {
      map['cmc'] = Variable<double>(cmc.value);
    }
    if (typeLine.present) {
      map['type_line'] = Variable<String>(typeLine.value);
    }
    if (oracleText.present) {
      map['oracle_text'] = Variable<String>(oracleText.value);
    }
    if (colors.present) {
      map['colors'] = Variable<int>(colors.value);
    }
    if (colorIdentity.present) {
      map['color_identity'] = Variable<int>(colorIdentity.value);
    }
    if (keywords.present) {
      map['keywords'] = Variable<String>(keywords.value);
    }
    if (legalities.present) {
      map['legalities'] = Variable<String>(legalities.value);
    }
    if (power.present) {
      map['power'] = Variable<String>(power.value);
    }
    if (toughness.present) {
      map['toughness'] = Variable<String>(toughness.value);
    }
    if (loyalty.present) {
      map['loyalty'] = Variable<String>(loyalty.value);
    }
    if (defense.present) {
      map['defense'] = Variable<String>(defense.value);
    }
    if (faces.present) {
      map['faces'] = Variable<String>(faces.value);
    }
    if (isExtra.present) {
      map['is_extra'] = Variable<bool>(isExtra.value);
    }
    if (reserved.present) {
      map['reserved'] = Variable<bool>(reserved.value);
    }
    if (gameChanger.present) {
      map['game_changer'] = Variable<bool>(gameChanger.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OracleCardsCompanion(')
          ..write('id: $id, ')
          ..write('oracleId: $oracleId, ')
          ..write('name: $name, ')
          ..write('layout: $layout, ')
          ..write('manaCost: $manaCost, ')
          ..write('cmc: $cmc, ')
          ..write('typeLine: $typeLine, ')
          ..write('oracleText: $oracleText, ')
          ..write('colors: $colors, ')
          ..write('colorIdentity: $colorIdentity, ')
          ..write('keywords: $keywords, ')
          ..write('legalities: $legalities, ')
          ..write('power: $power, ')
          ..write('toughness: $toughness, ')
          ..write('loyalty: $loyalty, ')
          ..write('defense: $defense, ')
          ..write('faces: $faces, ')
          ..write('isExtra: $isExtra, ')
          ..write('reserved: $reserved, ')
          ..write('gameChanger: $gameChanger')
          ..write(')'))
        .toString();
  }
}

class Printings extends Table with TableInfo<Printings, Printing> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Printings(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _scryfallIdMeta = const VerificationMeta(
    'scryfallId',
  );
  late final GeneratedColumn<String> scryfallId = GeneratedColumn<String>(
    'scryfall_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL UNIQUE',
  );
  static const VerificationMeta _oracleIdMeta = const VerificationMeta(
    'oracleId',
  );
  late final GeneratedColumn<String> oracleId = GeneratedColumn<String>(
    'oracle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES oracle_cards(oracle_id)',
  );
  static const VerificationMeta _setCodeMeta = const VerificationMeta(
    'setCode',
  );
  late final GeneratedColumn<String> setCode = GeneratedColumn<String>(
    'set_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES sets(code)',
  );
  static const VerificationMeta _collectorNumberMeta = const VerificationMeta(
    'collectorNumber',
  );
  late final GeneratedColumn<String> collectorNumber = GeneratedColumn<String>(
    'collector_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _rarityMeta = const VerificationMeta('rarity');
  late final GeneratedColumn<String> rarity = GeneratedColumn<String>(
    'rarity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _artistMeta = const VerificationMeta('artist');
  late final GeneratedColumn<String> artist = GeneratedColumn<String>(
    'artist',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _finishesMeta = const VerificationMeta(
    'finishes',
  );
  late final GeneratedColumn<int> finishes = GeneratedColumn<int>(
    'finishes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _releasedAtMeta = const VerificationMeta(
    'releasedAt',
  );
  late final GeneratedColumn<String> releasedAt = GeneratedColumn<String>(
    'released_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _imageStatusMeta = const VerificationMeta(
    'imageStatus',
  );
  late final GeneratedColumn<String> imageStatus = GeneratedColumn<String>(
    'image_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _imageUriMeta = const VerificationMeta(
    'imageUri',
  );
  late final GeneratedColumn<String> imageUri = GeneratedColumn<String>(
    'image_uri',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _printedNameMeta = const VerificationMeta(
    'printedName',
  );
  late final GeneratedColumn<String> printedName = GeneratedColumn<String>(
    'printed_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _printedTypeLineMeta = const VerificationMeta(
    'printedTypeLine',
  );
  late final GeneratedColumn<String> printedTypeLine = GeneratedColumn<String>(
    'printed_type_line',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _printedTextMeta = const VerificationMeta(
    'printedText',
  );
  late final GeneratedColumn<String> printedText = GeneratedColumn<String>(
    'printed_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _flavorTextMeta = const VerificationMeta(
    'flavorText',
  );
  late final GeneratedColumn<String> flavorText = GeneratedColumn<String>(
    'flavor_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _facesMeta = const VerificationMeta('faces');
  late final GeneratedColumn<String> faces = GeneratedColumn<String>(
    'faces',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _borderColorMeta = const VerificationMeta(
    'borderColor',
  );
  late final GeneratedColumn<String> borderColor = GeneratedColumn<String>(
    'border_color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _frameMeta = const VerificationMeta('frame');
  late final GeneratedColumn<String> frame = GeneratedColumn<String>(
    'frame',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _frameEffectsMeta = const VerificationMeta(
    'frameEffects',
  );
  late final GeneratedColumn<String> frameEffects = GeneratedColumn<String>(
    'frame_effects',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _promoTypesMeta = const VerificationMeta(
    'promoTypes',
  );
  late final GeneratedColumn<String> promoTypes = GeneratedColumn<String>(
    'promo_types',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _fullArtMeta = const VerificationMeta(
    'fullArt',
  );
  late final GeneratedColumn<bool> fullArt = GeneratedColumn<bool>(
    'full_art',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _promoMeta = const VerificationMeta('promo');
  late final GeneratedColumn<bool> promo = GeneratedColumn<bool>(
    'promo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _cardmarketIdMeta = const VerificationMeta(
    'cardmarketId',
  );
  late final GeneratedColumn<int> cardmarketId = GeneratedColumn<int>(
    'cardmarket_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scryfallId,
    oracleId,
    setCode,
    collectorNumber,
    lang,
    rarity,
    artist,
    finishes,
    releasedAt,
    imageStatus,
    imageUri,
    printedName,
    printedTypeLine,
    printedText,
    flavorText,
    faces,
    borderColor,
    frame,
    frameEffects,
    promoTypes,
    fullArt,
    promo,
    cardmarketId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'printings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Printing> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('scryfall_id')) {
      context.handle(
        _scryfallIdMeta,
        scryfallId.isAcceptableOrUnknown(data['scryfall_id']!, _scryfallIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scryfallIdMeta);
    }
    if (data.containsKey('oracle_id')) {
      context.handle(
        _oracleIdMeta,
        oracleId.isAcceptableOrUnknown(data['oracle_id']!, _oracleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_oracleIdMeta);
    }
    if (data.containsKey('set_code')) {
      context.handle(
        _setCodeMeta,
        setCode.isAcceptableOrUnknown(data['set_code']!, _setCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_setCodeMeta);
    }
    if (data.containsKey('collector_number')) {
      context.handle(
        _collectorNumberMeta,
        collectorNumber.isAcceptableOrUnknown(
          data['collector_number']!,
          _collectorNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_collectorNumberMeta);
    }
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('rarity')) {
      context.handle(
        _rarityMeta,
        rarity.isAcceptableOrUnknown(data['rarity']!, _rarityMeta),
      );
    } else if (isInserting) {
      context.missing(_rarityMeta);
    }
    if (data.containsKey('artist')) {
      context.handle(
        _artistMeta,
        artist.isAcceptableOrUnknown(data['artist']!, _artistMeta),
      );
    }
    if (data.containsKey('finishes')) {
      context.handle(
        _finishesMeta,
        finishes.isAcceptableOrUnknown(data['finishes']!, _finishesMeta),
      );
    } else if (isInserting) {
      context.missing(_finishesMeta);
    }
    if (data.containsKey('released_at')) {
      context.handle(
        _releasedAtMeta,
        releasedAt.isAcceptableOrUnknown(data['released_at']!, _releasedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_releasedAtMeta);
    }
    if (data.containsKey('image_status')) {
      context.handle(
        _imageStatusMeta,
        imageStatus.isAcceptableOrUnknown(
          data['image_status']!,
          _imageStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_imageStatusMeta);
    }
    if (data.containsKey('image_uri')) {
      context.handle(
        _imageUriMeta,
        imageUri.isAcceptableOrUnknown(data['image_uri']!, _imageUriMeta),
      );
    }
    if (data.containsKey('printed_name')) {
      context.handle(
        _printedNameMeta,
        printedName.isAcceptableOrUnknown(
          data['printed_name']!,
          _printedNameMeta,
        ),
      );
    }
    if (data.containsKey('printed_type_line')) {
      context.handle(
        _printedTypeLineMeta,
        printedTypeLine.isAcceptableOrUnknown(
          data['printed_type_line']!,
          _printedTypeLineMeta,
        ),
      );
    }
    if (data.containsKey('printed_text')) {
      context.handle(
        _printedTextMeta,
        printedText.isAcceptableOrUnknown(
          data['printed_text']!,
          _printedTextMeta,
        ),
      );
    }
    if (data.containsKey('flavor_text')) {
      context.handle(
        _flavorTextMeta,
        flavorText.isAcceptableOrUnknown(data['flavor_text']!, _flavorTextMeta),
      );
    }
    if (data.containsKey('faces')) {
      context.handle(
        _facesMeta,
        faces.isAcceptableOrUnknown(data['faces']!, _facesMeta),
      );
    }
    if (data.containsKey('border_color')) {
      context.handle(
        _borderColorMeta,
        borderColor.isAcceptableOrUnknown(
          data['border_color']!,
          _borderColorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_borderColorMeta);
    }
    if (data.containsKey('frame')) {
      context.handle(
        _frameMeta,
        frame.isAcceptableOrUnknown(data['frame']!, _frameMeta),
      );
    } else if (isInserting) {
      context.missing(_frameMeta);
    }
    if (data.containsKey('frame_effects')) {
      context.handle(
        _frameEffectsMeta,
        frameEffects.isAcceptableOrUnknown(
          data['frame_effects']!,
          _frameEffectsMeta,
        ),
      );
    }
    if (data.containsKey('promo_types')) {
      context.handle(
        _promoTypesMeta,
        promoTypes.isAcceptableOrUnknown(data['promo_types']!, _promoTypesMeta),
      );
    }
    if (data.containsKey('full_art')) {
      context.handle(
        _fullArtMeta,
        fullArt.isAcceptableOrUnknown(data['full_art']!, _fullArtMeta),
      );
    } else if (isInserting) {
      context.missing(_fullArtMeta);
    }
    if (data.containsKey('promo')) {
      context.handle(
        _promoMeta,
        promo.isAcceptableOrUnknown(data['promo']!, _promoMeta),
      );
    } else if (isInserting) {
      context.missing(_promoMeta);
    }
    if (data.containsKey('cardmarket_id')) {
      context.handle(
        _cardmarketIdMeta,
        cardmarketId.isAcceptableOrUnknown(
          data['cardmarket_id']!,
          _cardmarketIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Printing map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Printing(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      scryfallId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scryfall_id'],
      )!,
      oracleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oracle_id'],
      )!,
      setCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_code'],
      )!,
      collectorNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collector_number'],
      )!,
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
      rarity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rarity'],
      )!,
      artist: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artist'],
      ),
      finishes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}finishes'],
      )!,
      releasedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}released_at'],
      )!,
      imageStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_status'],
      )!,
      imageUri: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_uri'],
      ),
      printedName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}printed_name'],
      ),
      printedTypeLine: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}printed_type_line'],
      ),
      printedText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}printed_text'],
      ),
      flavorText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flavor_text'],
      ),
      faces: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}faces'],
      ),
      borderColor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}border_color'],
      )!,
      frame: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frame'],
      )!,
      frameEffects: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frame_effects'],
      ),
      promoTypes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}promo_types'],
      ),
      fullArt: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}full_art'],
      )!,
      promo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}promo'],
      )!,
      cardmarketId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cardmarket_id'],
      ),
    );
  }

  @override
  Printings createAlias(String alias) {
    return Printings(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class Printing extends DataClass implements Insertable<Printing> {
  final int id;
  final String scryfallId;
  final String oracleId;
  final String setCode;
  final String collectorNumber;
  final String lang;
  final String rarity;
  final String? artist;
  final int finishes;
  final String releasedAt;
  final String imageStatus;
  final String? imageUri;
  final String? printedName;
  final String? printedTypeLine;
  final String? printedText;
  final String? flavorText;
  final String? faces;
  final String borderColor;
  final String frame;
  final String? frameEffects;
  final String? promoTypes;
  final bool fullArt;
  final bool promo;
  final int? cardmarketId;
  const Printing({
    required this.id,
    required this.scryfallId,
    required this.oracleId,
    required this.setCode,
    required this.collectorNumber,
    required this.lang,
    required this.rarity,
    this.artist,
    required this.finishes,
    required this.releasedAt,
    required this.imageStatus,
    this.imageUri,
    this.printedName,
    this.printedTypeLine,
    this.printedText,
    this.flavorText,
    this.faces,
    required this.borderColor,
    required this.frame,
    this.frameEffects,
    this.promoTypes,
    required this.fullArt,
    required this.promo,
    this.cardmarketId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['scryfall_id'] = Variable<String>(scryfallId);
    map['oracle_id'] = Variable<String>(oracleId);
    map['set_code'] = Variable<String>(setCode);
    map['collector_number'] = Variable<String>(collectorNumber);
    map['lang'] = Variable<String>(lang);
    map['rarity'] = Variable<String>(rarity);
    if (!nullToAbsent || artist != null) {
      map['artist'] = Variable<String>(artist);
    }
    map['finishes'] = Variable<int>(finishes);
    map['released_at'] = Variable<String>(releasedAt);
    map['image_status'] = Variable<String>(imageStatus);
    if (!nullToAbsent || imageUri != null) {
      map['image_uri'] = Variable<String>(imageUri);
    }
    if (!nullToAbsent || printedName != null) {
      map['printed_name'] = Variable<String>(printedName);
    }
    if (!nullToAbsent || printedTypeLine != null) {
      map['printed_type_line'] = Variable<String>(printedTypeLine);
    }
    if (!nullToAbsent || printedText != null) {
      map['printed_text'] = Variable<String>(printedText);
    }
    if (!nullToAbsent || flavorText != null) {
      map['flavor_text'] = Variable<String>(flavorText);
    }
    if (!nullToAbsent || faces != null) {
      map['faces'] = Variable<String>(faces);
    }
    map['border_color'] = Variable<String>(borderColor);
    map['frame'] = Variable<String>(frame);
    if (!nullToAbsent || frameEffects != null) {
      map['frame_effects'] = Variable<String>(frameEffects);
    }
    if (!nullToAbsent || promoTypes != null) {
      map['promo_types'] = Variable<String>(promoTypes);
    }
    map['full_art'] = Variable<bool>(fullArt);
    map['promo'] = Variable<bool>(promo);
    if (!nullToAbsent || cardmarketId != null) {
      map['cardmarket_id'] = Variable<int>(cardmarketId);
    }
    return map;
  }

  PrintingsCompanion toCompanion(bool nullToAbsent) {
    return PrintingsCompanion(
      id: Value(id),
      scryfallId: Value(scryfallId),
      oracleId: Value(oracleId),
      setCode: Value(setCode),
      collectorNumber: Value(collectorNumber),
      lang: Value(lang),
      rarity: Value(rarity),
      artist: artist == null && nullToAbsent
          ? const Value.absent()
          : Value(artist),
      finishes: Value(finishes),
      releasedAt: Value(releasedAt),
      imageStatus: Value(imageStatus),
      imageUri: imageUri == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUri),
      printedName: printedName == null && nullToAbsent
          ? const Value.absent()
          : Value(printedName),
      printedTypeLine: printedTypeLine == null && nullToAbsent
          ? const Value.absent()
          : Value(printedTypeLine),
      printedText: printedText == null && nullToAbsent
          ? const Value.absent()
          : Value(printedText),
      flavorText: flavorText == null && nullToAbsent
          ? const Value.absent()
          : Value(flavorText),
      faces: faces == null && nullToAbsent
          ? const Value.absent()
          : Value(faces),
      borderColor: Value(borderColor),
      frame: Value(frame),
      frameEffects: frameEffects == null && nullToAbsent
          ? const Value.absent()
          : Value(frameEffects),
      promoTypes: promoTypes == null && nullToAbsent
          ? const Value.absent()
          : Value(promoTypes),
      fullArt: Value(fullArt),
      promo: Value(promo),
      cardmarketId: cardmarketId == null && nullToAbsent
          ? const Value.absent()
          : Value(cardmarketId),
    );
  }

  factory Printing.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Printing(
      id: serializer.fromJson<int>(json['id']),
      scryfallId: serializer.fromJson<String>(json['scryfall_id']),
      oracleId: serializer.fromJson<String>(json['oracle_id']),
      setCode: serializer.fromJson<String>(json['set_code']),
      collectorNumber: serializer.fromJson<String>(json['collector_number']),
      lang: serializer.fromJson<String>(json['lang']),
      rarity: serializer.fromJson<String>(json['rarity']),
      artist: serializer.fromJson<String?>(json['artist']),
      finishes: serializer.fromJson<int>(json['finishes']),
      releasedAt: serializer.fromJson<String>(json['released_at']),
      imageStatus: serializer.fromJson<String>(json['image_status']),
      imageUri: serializer.fromJson<String?>(json['image_uri']),
      printedName: serializer.fromJson<String?>(json['printed_name']),
      printedTypeLine: serializer.fromJson<String?>(json['printed_type_line']),
      printedText: serializer.fromJson<String?>(json['printed_text']),
      flavorText: serializer.fromJson<String?>(json['flavor_text']),
      faces: serializer.fromJson<String?>(json['faces']),
      borderColor: serializer.fromJson<String>(json['border_color']),
      frame: serializer.fromJson<String>(json['frame']),
      frameEffects: serializer.fromJson<String?>(json['frame_effects']),
      promoTypes: serializer.fromJson<String?>(json['promo_types']),
      fullArt: serializer.fromJson<bool>(json['full_art']),
      promo: serializer.fromJson<bool>(json['promo']),
      cardmarketId: serializer.fromJson<int?>(json['cardmarket_id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'scryfall_id': serializer.toJson<String>(scryfallId),
      'oracle_id': serializer.toJson<String>(oracleId),
      'set_code': serializer.toJson<String>(setCode),
      'collector_number': serializer.toJson<String>(collectorNumber),
      'lang': serializer.toJson<String>(lang),
      'rarity': serializer.toJson<String>(rarity),
      'artist': serializer.toJson<String?>(artist),
      'finishes': serializer.toJson<int>(finishes),
      'released_at': serializer.toJson<String>(releasedAt),
      'image_status': serializer.toJson<String>(imageStatus),
      'image_uri': serializer.toJson<String?>(imageUri),
      'printed_name': serializer.toJson<String?>(printedName),
      'printed_type_line': serializer.toJson<String?>(printedTypeLine),
      'printed_text': serializer.toJson<String?>(printedText),
      'flavor_text': serializer.toJson<String?>(flavorText),
      'faces': serializer.toJson<String?>(faces),
      'border_color': serializer.toJson<String>(borderColor),
      'frame': serializer.toJson<String>(frame),
      'frame_effects': serializer.toJson<String?>(frameEffects),
      'promo_types': serializer.toJson<String?>(promoTypes),
      'full_art': serializer.toJson<bool>(fullArt),
      'promo': serializer.toJson<bool>(promo),
      'cardmarket_id': serializer.toJson<int?>(cardmarketId),
    };
  }

  Printing copyWith({
    int? id,
    String? scryfallId,
    String? oracleId,
    String? setCode,
    String? collectorNumber,
    String? lang,
    String? rarity,
    Value<String?> artist = const Value.absent(),
    int? finishes,
    String? releasedAt,
    String? imageStatus,
    Value<String?> imageUri = const Value.absent(),
    Value<String?> printedName = const Value.absent(),
    Value<String?> printedTypeLine = const Value.absent(),
    Value<String?> printedText = const Value.absent(),
    Value<String?> flavorText = const Value.absent(),
    Value<String?> faces = const Value.absent(),
    String? borderColor,
    String? frame,
    Value<String?> frameEffects = const Value.absent(),
    Value<String?> promoTypes = const Value.absent(),
    bool? fullArt,
    bool? promo,
    Value<int?> cardmarketId = const Value.absent(),
  }) => Printing(
    id: id ?? this.id,
    scryfallId: scryfallId ?? this.scryfallId,
    oracleId: oracleId ?? this.oracleId,
    setCode: setCode ?? this.setCode,
    collectorNumber: collectorNumber ?? this.collectorNumber,
    lang: lang ?? this.lang,
    rarity: rarity ?? this.rarity,
    artist: artist.present ? artist.value : this.artist,
    finishes: finishes ?? this.finishes,
    releasedAt: releasedAt ?? this.releasedAt,
    imageStatus: imageStatus ?? this.imageStatus,
    imageUri: imageUri.present ? imageUri.value : this.imageUri,
    printedName: printedName.present ? printedName.value : this.printedName,
    printedTypeLine: printedTypeLine.present
        ? printedTypeLine.value
        : this.printedTypeLine,
    printedText: printedText.present ? printedText.value : this.printedText,
    flavorText: flavorText.present ? flavorText.value : this.flavorText,
    faces: faces.present ? faces.value : this.faces,
    borderColor: borderColor ?? this.borderColor,
    frame: frame ?? this.frame,
    frameEffects: frameEffects.present ? frameEffects.value : this.frameEffects,
    promoTypes: promoTypes.present ? promoTypes.value : this.promoTypes,
    fullArt: fullArt ?? this.fullArt,
    promo: promo ?? this.promo,
    cardmarketId: cardmarketId.present ? cardmarketId.value : this.cardmarketId,
  );
  Printing copyWithCompanion(PrintingsCompanion data) {
    return Printing(
      id: data.id.present ? data.id.value : this.id,
      scryfallId: data.scryfallId.present
          ? data.scryfallId.value
          : this.scryfallId,
      oracleId: data.oracleId.present ? data.oracleId.value : this.oracleId,
      setCode: data.setCode.present ? data.setCode.value : this.setCode,
      collectorNumber: data.collectorNumber.present
          ? data.collectorNumber.value
          : this.collectorNumber,
      lang: data.lang.present ? data.lang.value : this.lang,
      rarity: data.rarity.present ? data.rarity.value : this.rarity,
      artist: data.artist.present ? data.artist.value : this.artist,
      finishes: data.finishes.present ? data.finishes.value : this.finishes,
      releasedAt: data.releasedAt.present
          ? data.releasedAt.value
          : this.releasedAt,
      imageStatus: data.imageStatus.present
          ? data.imageStatus.value
          : this.imageStatus,
      imageUri: data.imageUri.present ? data.imageUri.value : this.imageUri,
      printedName: data.printedName.present
          ? data.printedName.value
          : this.printedName,
      printedTypeLine: data.printedTypeLine.present
          ? data.printedTypeLine.value
          : this.printedTypeLine,
      printedText: data.printedText.present
          ? data.printedText.value
          : this.printedText,
      flavorText: data.flavorText.present
          ? data.flavorText.value
          : this.flavorText,
      faces: data.faces.present ? data.faces.value : this.faces,
      borderColor: data.borderColor.present
          ? data.borderColor.value
          : this.borderColor,
      frame: data.frame.present ? data.frame.value : this.frame,
      frameEffects: data.frameEffects.present
          ? data.frameEffects.value
          : this.frameEffects,
      promoTypes: data.promoTypes.present
          ? data.promoTypes.value
          : this.promoTypes,
      fullArt: data.fullArt.present ? data.fullArt.value : this.fullArt,
      promo: data.promo.present ? data.promo.value : this.promo,
      cardmarketId: data.cardmarketId.present
          ? data.cardmarketId.value
          : this.cardmarketId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Printing(')
          ..write('id: $id, ')
          ..write('scryfallId: $scryfallId, ')
          ..write('oracleId: $oracleId, ')
          ..write('setCode: $setCode, ')
          ..write('collectorNumber: $collectorNumber, ')
          ..write('lang: $lang, ')
          ..write('rarity: $rarity, ')
          ..write('artist: $artist, ')
          ..write('finishes: $finishes, ')
          ..write('releasedAt: $releasedAt, ')
          ..write('imageStatus: $imageStatus, ')
          ..write('imageUri: $imageUri, ')
          ..write('printedName: $printedName, ')
          ..write('printedTypeLine: $printedTypeLine, ')
          ..write('printedText: $printedText, ')
          ..write('flavorText: $flavorText, ')
          ..write('faces: $faces, ')
          ..write('borderColor: $borderColor, ')
          ..write('frame: $frame, ')
          ..write('frameEffects: $frameEffects, ')
          ..write('promoTypes: $promoTypes, ')
          ..write('fullArt: $fullArt, ')
          ..write('promo: $promo, ')
          ..write('cardmarketId: $cardmarketId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    scryfallId,
    oracleId,
    setCode,
    collectorNumber,
    lang,
    rarity,
    artist,
    finishes,
    releasedAt,
    imageStatus,
    imageUri,
    printedName,
    printedTypeLine,
    printedText,
    flavorText,
    faces,
    borderColor,
    frame,
    frameEffects,
    promoTypes,
    fullArt,
    promo,
    cardmarketId,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Printing &&
          other.id == this.id &&
          other.scryfallId == this.scryfallId &&
          other.oracleId == this.oracleId &&
          other.setCode == this.setCode &&
          other.collectorNumber == this.collectorNumber &&
          other.lang == this.lang &&
          other.rarity == this.rarity &&
          other.artist == this.artist &&
          other.finishes == this.finishes &&
          other.releasedAt == this.releasedAt &&
          other.imageStatus == this.imageStatus &&
          other.imageUri == this.imageUri &&
          other.printedName == this.printedName &&
          other.printedTypeLine == this.printedTypeLine &&
          other.printedText == this.printedText &&
          other.flavorText == this.flavorText &&
          other.faces == this.faces &&
          other.borderColor == this.borderColor &&
          other.frame == this.frame &&
          other.frameEffects == this.frameEffects &&
          other.promoTypes == this.promoTypes &&
          other.fullArt == this.fullArt &&
          other.promo == this.promo &&
          other.cardmarketId == this.cardmarketId);
}

class PrintingsCompanion extends UpdateCompanion<Printing> {
  final Value<int> id;
  final Value<String> scryfallId;
  final Value<String> oracleId;
  final Value<String> setCode;
  final Value<String> collectorNumber;
  final Value<String> lang;
  final Value<String> rarity;
  final Value<String?> artist;
  final Value<int> finishes;
  final Value<String> releasedAt;
  final Value<String> imageStatus;
  final Value<String?> imageUri;
  final Value<String?> printedName;
  final Value<String?> printedTypeLine;
  final Value<String?> printedText;
  final Value<String?> flavorText;
  final Value<String?> faces;
  final Value<String> borderColor;
  final Value<String> frame;
  final Value<String?> frameEffects;
  final Value<String?> promoTypes;
  final Value<bool> fullArt;
  final Value<bool> promo;
  final Value<int?> cardmarketId;
  const PrintingsCompanion({
    this.id = const Value.absent(),
    this.scryfallId = const Value.absent(),
    this.oracleId = const Value.absent(),
    this.setCode = const Value.absent(),
    this.collectorNumber = const Value.absent(),
    this.lang = const Value.absent(),
    this.rarity = const Value.absent(),
    this.artist = const Value.absent(),
    this.finishes = const Value.absent(),
    this.releasedAt = const Value.absent(),
    this.imageStatus = const Value.absent(),
    this.imageUri = const Value.absent(),
    this.printedName = const Value.absent(),
    this.printedTypeLine = const Value.absent(),
    this.printedText = const Value.absent(),
    this.flavorText = const Value.absent(),
    this.faces = const Value.absent(),
    this.borderColor = const Value.absent(),
    this.frame = const Value.absent(),
    this.frameEffects = const Value.absent(),
    this.promoTypes = const Value.absent(),
    this.fullArt = const Value.absent(),
    this.promo = const Value.absent(),
    this.cardmarketId = const Value.absent(),
  });
  PrintingsCompanion.insert({
    this.id = const Value.absent(),
    required String scryfallId,
    required String oracleId,
    required String setCode,
    required String collectorNumber,
    required String lang,
    required String rarity,
    this.artist = const Value.absent(),
    required int finishes,
    required String releasedAt,
    required String imageStatus,
    this.imageUri = const Value.absent(),
    this.printedName = const Value.absent(),
    this.printedTypeLine = const Value.absent(),
    this.printedText = const Value.absent(),
    this.flavorText = const Value.absent(),
    this.faces = const Value.absent(),
    required String borderColor,
    required String frame,
    this.frameEffects = const Value.absent(),
    this.promoTypes = const Value.absent(),
    required bool fullArt,
    required bool promo,
    this.cardmarketId = const Value.absent(),
  }) : scryfallId = Value(scryfallId),
       oracleId = Value(oracleId),
       setCode = Value(setCode),
       collectorNumber = Value(collectorNumber),
       lang = Value(lang),
       rarity = Value(rarity),
       finishes = Value(finishes),
       releasedAt = Value(releasedAt),
       imageStatus = Value(imageStatus),
       borderColor = Value(borderColor),
       frame = Value(frame),
       fullArt = Value(fullArt),
       promo = Value(promo);
  static Insertable<Printing> custom({
    Expression<int>? id,
    Expression<String>? scryfallId,
    Expression<String>? oracleId,
    Expression<String>? setCode,
    Expression<String>? collectorNumber,
    Expression<String>? lang,
    Expression<String>? rarity,
    Expression<String>? artist,
    Expression<int>? finishes,
    Expression<String>? releasedAt,
    Expression<String>? imageStatus,
    Expression<String>? imageUri,
    Expression<String>? printedName,
    Expression<String>? printedTypeLine,
    Expression<String>? printedText,
    Expression<String>? flavorText,
    Expression<String>? faces,
    Expression<String>? borderColor,
    Expression<String>? frame,
    Expression<String>? frameEffects,
    Expression<String>? promoTypes,
    Expression<bool>? fullArt,
    Expression<bool>? promo,
    Expression<int>? cardmarketId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scryfallId != null) 'scryfall_id': scryfallId,
      if (oracleId != null) 'oracle_id': oracleId,
      if (setCode != null) 'set_code': setCode,
      if (collectorNumber != null) 'collector_number': collectorNumber,
      if (lang != null) 'lang': lang,
      if (rarity != null) 'rarity': rarity,
      if (artist != null) 'artist': artist,
      if (finishes != null) 'finishes': finishes,
      if (releasedAt != null) 'released_at': releasedAt,
      if (imageStatus != null) 'image_status': imageStatus,
      if (imageUri != null) 'image_uri': imageUri,
      if (printedName != null) 'printed_name': printedName,
      if (printedTypeLine != null) 'printed_type_line': printedTypeLine,
      if (printedText != null) 'printed_text': printedText,
      if (flavorText != null) 'flavor_text': flavorText,
      if (faces != null) 'faces': faces,
      if (borderColor != null) 'border_color': borderColor,
      if (frame != null) 'frame': frame,
      if (frameEffects != null) 'frame_effects': frameEffects,
      if (promoTypes != null) 'promo_types': promoTypes,
      if (fullArt != null) 'full_art': fullArt,
      if (promo != null) 'promo': promo,
      if (cardmarketId != null) 'cardmarket_id': cardmarketId,
    });
  }

  PrintingsCompanion copyWith({
    Value<int>? id,
    Value<String>? scryfallId,
    Value<String>? oracleId,
    Value<String>? setCode,
    Value<String>? collectorNumber,
    Value<String>? lang,
    Value<String>? rarity,
    Value<String?>? artist,
    Value<int>? finishes,
    Value<String>? releasedAt,
    Value<String>? imageStatus,
    Value<String?>? imageUri,
    Value<String?>? printedName,
    Value<String?>? printedTypeLine,
    Value<String?>? printedText,
    Value<String?>? flavorText,
    Value<String?>? faces,
    Value<String>? borderColor,
    Value<String>? frame,
    Value<String?>? frameEffects,
    Value<String?>? promoTypes,
    Value<bool>? fullArt,
    Value<bool>? promo,
    Value<int?>? cardmarketId,
  }) {
    return PrintingsCompanion(
      id: id ?? this.id,
      scryfallId: scryfallId ?? this.scryfallId,
      oracleId: oracleId ?? this.oracleId,
      setCode: setCode ?? this.setCode,
      collectorNumber: collectorNumber ?? this.collectorNumber,
      lang: lang ?? this.lang,
      rarity: rarity ?? this.rarity,
      artist: artist ?? this.artist,
      finishes: finishes ?? this.finishes,
      releasedAt: releasedAt ?? this.releasedAt,
      imageStatus: imageStatus ?? this.imageStatus,
      imageUri: imageUri ?? this.imageUri,
      printedName: printedName ?? this.printedName,
      printedTypeLine: printedTypeLine ?? this.printedTypeLine,
      printedText: printedText ?? this.printedText,
      flavorText: flavorText ?? this.flavorText,
      faces: faces ?? this.faces,
      borderColor: borderColor ?? this.borderColor,
      frame: frame ?? this.frame,
      frameEffects: frameEffects ?? this.frameEffects,
      promoTypes: promoTypes ?? this.promoTypes,
      fullArt: fullArt ?? this.fullArt,
      promo: promo ?? this.promo,
      cardmarketId: cardmarketId ?? this.cardmarketId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (scryfallId.present) {
      map['scryfall_id'] = Variable<String>(scryfallId.value);
    }
    if (oracleId.present) {
      map['oracle_id'] = Variable<String>(oracleId.value);
    }
    if (setCode.present) {
      map['set_code'] = Variable<String>(setCode.value);
    }
    if (collectorNumber.present) {
      map['collector_number'] = Variable<String>(collectorNumber.value);
    }
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (rarity.present) {
      map['rarity'] = Variable<String>(rarity.value);
    }
    if (artist.present) {
      map['artist'] = Variable<String>(artist.value);
    }
    if (finishes.present) {
      map['finishes'] = Variable<int>(finishes.value);
    }
    if (releasedAt.present) {
      map['released_at'] = Variable<String>(releasedAt.value);
    }
    if (imageStatus.present) {
      map['image_status'] = Variable<String>(imageStatus.value);
    }
    if (imageUri.present) {
      map['image_uri'] = Variable<String>(imageUri.value);
    }
    if (printedName.present) {
      map['printed_name'] = Variable<String>(printedName.value);
    }
    if (printedTypeLine.present) {
      map['printed_type_line'] = Variable<String>(printedTypeLine.value);
    }
    if (printedText.present) {
      map['printed_text'] = Variable<String>(printedText.value);
    }
    if (flavorText.present) {
      map['flavor_text'] = Variable<String>(flavorText.value);
    }
    if (faces.present) {
      map['faces'] = Variable<String>(faces.value);
    }
    if (borderColor.present) {
      map['border_color'] = Variable<String>(borderColor.value);
    }
    if (frame.present) {
      map['frame'] = Variable<String>(frame.value);
    }
    if (frameEffects.present) {
      map['frame_effects'] = Variable<String>(frameEffects.value);
    }
    if (promoTypes.present) {
      map['promo_types'] = Variable<String>(promoTypes.value);
    }
    if (fullArt.present) {
      map['full_art'] = Variable<bool>(fullArt.value);
    }
    if (promo.present) {
      map['promo'] = Variable<bool>(promo.value);
    }
    if (cardmarketId.present) {
      map['cardmarket_id'] = Variable<int>(cardmarketId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrintingsCompanion(')
          ..write('id: $id, ')
          ..write('scryfallId: $scryfallId, ')
          ..write('oracleId: $oracleId, ')
          ..write('setCode: $setCode, ')
          ..write('collectorNumber: $collectorNumber, ')
          ..write('lang: $lang, ')
          ..write('rarity: $rarity, ')
          ..write('artist: $artist, ')
          ..write('finishes: $finishes, ')
          ..write('releasedAt: $releasedAt, ')
          ..write('imageStatus: $imageStatus, ')
          ..write('imageUri: $imageUri, ')
          ..write('printedName: $printedName, ')
          ..write('printedTypeLine: $printedTypeLine, ')
          ..write('printedText: $printedText, ')
          ..write('flavorText: $flavorText, ')
          ..write('faces: $faces, ')
          ..write('borderColor: $borderColor, ')
          ..write('frame: $frame, ')
          ..write('frameEffects: $frameEffects, ')
          ..write('promoTypes: $promoTypes, ')
          ..write('fullArt: $fullArt, ')
          ..write('promo: $promo, ')
          ..write('cardmarketId: $cardmarketId')
          ..write(')'))
        .toString();
  }
}

class Prices extends Table with TableInfo<Prices, PriceEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Prices(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _scryfallIdMeta = const VerificationMeta(
    'scryfallId',
  );
  late final GeneratedColumn<String> scryfallId = GeneratedColumn<String>(
    'scryfall_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _eurMeta = const VerificationMeta('eur');
  late final GeneratedColumn<int> eur = GeneratedColumn<int>(
    'eur',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _eurFoilMeta = const VerificationMeta(
    'eurFoil',
  );
  late final GeneratedColumn<int> eurFoil = GeneratedColumn<int>(
    'eur_foil',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _eurEtchedMeta = const VerificationMeta(
    'eurEtched',
  );
  late final GeneratedColumn<int> eurEtched = GeneratedColumn<int>(
    'eur_etched',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _usdMeta = const VerificationMeta('usd');
  late final GeneratedColumn<int> usd = GeneratedColumn<int>(
    'usd',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _usdFoilMeta = const VerificationMeta(
    'usdFoil',
  );
  late final GeneratedColumn<int> usdFoil = GeneratedColumn<int>(
    'usd_foil',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _usdEtchedMeta = const VerificationMeta(
    'usdEtched',
  );
  late final GeneratedColumn<int> usdEtched = GeneratedColumn<int>(
    'usd_etched',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    scryfallId,
    eur,
    eurFoil,
    eurEtched,
    usd,
    usdFoil,
    usdEtched,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prices';
  @override
  VerificationContext validateIntegrity(
    Insertable<PriceEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('scryfall_id')) {
      context.handle(
        _scryfallIdMeta,
        scryfallId.isAcceptableOrUnknown(data['scryfall_id']!, _scryfallIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scryfallIdMeta);
    }
    if (data.containsKey('eur')) {
      context.handle(
        _eurMeta,
        eur.isAcceptableOrUnknown(data['eur']!, _eurMeta),
      );
    }
    if (data.containsKey('eur_foil')) {
      context.handle(
        _eurFoilMeta,
        eurFoil.isAcceptableOrUnknown(data['eur_foil']!, _eurFoilMeta),
      );
    }
    if (data.containsKey('eur_etched')) {
      context.handle(
        _eurEtchedMeta,
        eurEtched.isAcceptableOrUnknown(data['eur_etched']!, _eurEtchedMeta),
      );
    }
    if (data.containsKey('usd')) {
      context.handle(
        _usdMeta,
        usd.isAcceptableOrUnknown(data['usd']!, _usdMeta),
      );
    }
    if (data.containsKey('usd_foil')) {
      context.handle(
        _usdFoilMeta,
        usdFoil.isAcceptableOrUnknown(data['usd_foil']!, _usdFoilMeta),
      );
    }
    if (data.containsKey('usd_etched')) {
      context.handle(
        _usdEtchedMeta,
        usdEtched.isAcceptableOrUnknown(data['usd_etched']!, _usdEtchedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {scryfallId};
  @override
  PriceEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PriceEntry(
      scryfallId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scryfall_id'],
      )!,
      eur: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}eur'],
      ),
      eurFoil: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}eur_foil'],
      ),
      eurEtched: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}eur_etched'],
      ),
      usd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}usd'],
      ),
      usdFoil: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}usd_foil'],
      ),
      usdEtched: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}usd_etched'],
      ),
    );
  }

  @override
  Prices createAlias(String alias) {
    return Prices(attachedDatabase, alias);
  }

  @override
  bool get withoutRowId => true;
  @override
  bool get dontWriteConstraints => true;
}

class PriceEntry extends DataClass implements Insertable<PriceEntry> {
  final String scryfallId;
  final int? eur;
  final int? eurFoil;
  final int? eurEtched;
  final int? usd;
  final int? usdFoil;
  final int? usdEtched;
  const PriceEntry({
    required this.scryfallId,
    this.eur,
    this.eurFoil,
    this.eurEtched,
    this.usd,
    this.usdFoil,
    this.usdEtched,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['scryfall_id'] = Variable<String>(scryfallId);
    if (!nullToAbsent || eur != null) {
      map['eur'] = Variable<int>(eur);
    }
    if (!nullToAbsent || eurFoil != null) {
      map['eur_foil'] = Variable<int>(eurFoil);
    }
    if (!nullToAbsent || eurEtched != null) {
      map['eur_etched'] = Variable<int>(eurEtched);
    }
    if (!nullToAbsent || usd != null) {
      map['usd'] = Variable<int>(usd);
    }
    if (!nullToAbsent || usdFoil != null) {
      map['usd_foil'] = Variable<int>(usdFoil);
    }
    if (!nullToAbsent || usdEtched != null) {
      map['usd_etched'] = Variable<int>(usdEtched);
    }
    return map;
  }

  PricesCompanion toCompanion(bool nullToAbsent) {
    return PricesCompanion(
      scryfallId: Value(scryfallId),
      eur: eur == null && nullToAbsent ? const Value.absent() : Value(eur),
      eurFoil: eurFoil == null && nullToAbsent
          ? const Value.absent()
          : Value(eurFoil),
      eurEtched: eurEtched == null && nullToAbsent
          ? const Value.absent()
          : Value(eurEtched),
      usd: usd == null && nullToAbsent ? const Value.absent() : Value(usd),
      usdFoil: usdFoil == null && nullToAbsent
          ? const Value.absent()
          : Value(usdFoil),
      usdEtched: usdEtched == null && nullToAbsent
          ? const Value.absent()
          : Value(usdEtched),
    );
  }

  factory PriceEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PriceEntry(
      scryfallId: serializer.fromJson<String>(json['scryfall_id']),
      eur: serializer.fromJson<int?>(json['eur']),
      eurFoil: serializer.fromJson<int?>(json['eur_foil']),
      eurEtched: serializer.fromJson<int?>(json['eur_etched']),
      usd: serializer.fromJson<int?>(json['usd']),
      usdFoil: serializer.fromJson<int?>(json['usd_foil']),
      usdEtched: serializer.fromJson<int?>(json['usd_etched']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'scryfall_id': serializer.toJson<String>(scryfallId),
      'eur': serializer.toJson<int?>(eur),
      'eur_foil': serializer.toJson<int?>(eurFoil),
      'eur_etched': serializer.toJson<int?>(eurEtched),
      'usd': serializer.toJson<int?>(usd),
      'usd_foil': serializer.toJson<int?>(usdFoil),
      'usd_etched': serializer.toJson<int?>(usdEtched),
    };
  }

  PriceEntry copyWith({
    String? scryfallId,
    Value<int?> eur = const Value.absent(),
    Value<int?> eurFoil = const Value.absent(),
    Value<int?> eurEtched = const Value.absent(),
    Value<int?> usd = const Value.absent(),
    Value<int?> usdFoil = const Value.absent(),
    Value<int?> usdEtched = const Value.absent(),
  }) => PriceEntry(
    scryfallId: scryfallId ?? this.scryfallId,
    eur: eur.present ? eur.value : this.eur,
    eurFoil: eurFoil.present ? eurFoil.value : this.eurFoil,
    eurEtched: eurEtched.present ? eurEtched.value : this.eurEtched,
    usd: usd.present ? usd.value : this.usd,
    usdFoil: usdFoil.present ? usdFoil.value : this.usdFoil,
    usdEtched: usdEtched.present ? usdEtched.value : this.usdEtched,
  );
  PriceEntry copyWithCompanion(PricesCompanion data) {
    return PriceEntry(
      scryfallId: data.scryfallId.present
          ? data.scryfallId.value
          : this.scryfallId,
      eur: data.eur.present ? data.eur.value : this.eur,
      eurFoil: data.eurFoil.present ? data.eurFoil.value : this.eurFoil,
      eurEtched: data.eurEtched.present ? data.eurEtched.value : this.eurEtched,
      usd: data.usd.present ? data.usd.value : this.usd,
      usdFoil: data.usdFoil.present ? data.usdFoil.value : this.usdFoil,
      usdEtched: data.usdEtched.present ? data.usdEtched.value : this.usdEtched,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PriceEntry(')
          ..write('scryfallId: $scryfallId, ')
          ..write('eur: $eur, ')
          ..write('eurFoil: $eurFoil, ')
          ..write('eurEtched: $eurEtched, ')
          ..write('usd: $usd, ')
          ..write('usdFoil: $usdFoil, ')
          ..write('usdEtched: $usdEtched')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(scryfallId, eur, eurFoil, eurEtched, usd, usdFoil, usdEtched);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PriceEntry &&
          other.scryfallId == this.scryfallId &&
          other.eur == this.eur &&
          other.eurFoil == this.eurFoil &&
          other.eurEtched == this.eurEtched &&
          other.usd == this.usd &&
          other.usdFoil == this.usdFoil &&
          other.usdEtched == this.usdEtched);
}

class PricesCompanion extends UpdateCompanion<PriceEntry> {
  final Value<String> scryfallId;
  final Value<int?> eur;
  final Value<int?> eurFoil;
  final Value<int?> eurEtched;
  final Value<int?> usd;
  final Value<int?> usdFoil;
  final Value<int?> usdEtched;
  const PricesCompanion({
    this.scryfallId = const Value.absent(),
    this.eur = const Value.absent(),
    this.eurFoil = const Value.absent(),
    this.eurEtched = const Value.absent(),
    this.usd = const Value.absent(),
    this.usdFoil = const Value.absent(),
    this.usdEtched = const Value.absent(),
  });
  PricesCompanion.insert({
    required String scryfallId,
    this.eur = const Value.absent(),
    this.eurFoil = const Value.absent(),
    this.eurEtched = const Value.absent(),
    this.usd = const Value.absent(),
    this.usdFoil = const Value.absent(),
    this.usdEtched = const Value.absent(),
  }) : scryfallId = Value(scryfallId);
  static Insertable<PriceEntry> custom({
    Expression<String>? scryfallId,
    Expression<int>? eur,
    Expression<int>? eurFoil,
    Expression<int>? eurEtched,
    Expression<int>? usd,
    Expression<int>? usdFoil,
    Expression<int>? usdEtched,
  }) {
    return RawValuesInsertable({
      if (scryfallId != null) 'scryfall_id': scryfallId,
      if (eur != null) 'eur': eur,
      if (eurFoil != null) 'eur_foil': eurFoil,
      if (eurEtched != null) 'eur_etched': eurEtched,
      if (usd != null) 'usd': usd,
      if (usdFoil != null) 'usd_foil': usdFoil,
      if (usdEtched != null) 'usd_etched': usdEtched,
    });
  }

  PricesCompanion copyWith({
    Value<String>? scryfallId,
    Value<int?>? eur,
    Value<int?>? eurFoil,
    Value<int?>? eurEtched,
    Value<int?>? usd,
    Value<int?>? usdFoil,
    Value<int?>? usdEtched,
  }) {
    return PricesCompanion(
      scryfallId: scryfallId ?? this.scryfallId,
      eur: eur ?? this.eur,
      eurFoil: eurFoil ?? this.eurFoil,
      eurEtched: eurEtched ?? this.eurEtched,
      usd: usd ?? this.usd,
      usdFoil: usdFoil ?? this.usdFoil,
      usdEtched: usdEtched ?? this.usdEtched,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (scryfallId.present) {
      map['scryfall_id'] = Variable<String>(scryfallId.value);
    }
    if (eur.present) {
      map['eur'] = Variable<int>(eur.value);
    }
    if (eurFoil.present) {
      map['eur_foil'] = Variable<int>(eurFoil.value);
    }
    if (eurEtched.present) {
      map['eur_etched'] = Variable<int>(eurEtched.value);
    }
    if (usd.present) {
      map['usd'] = Variable<int>(usd.value);
    }
    if (usdFoil.present) {
      map['usd_foil'] = Variable<int>(usdFoil.value);
    }
    if (usdEtched.present) {
      map['usd_etched'] = Variable<int>(usdEtched.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PricesCompanion(')
          ..write('scryfallId: $scryfallId, ')
          ..write('eur: $eur, ')
          ..write('eurFoil: $eurFoil, ')
          ..write('eurEtched: $eurEtched, ')
          ..write('usd: $usd, ')
          ..write('usdFoil: $usdFoil, ')
          ..write('usdEtched: $usdEtched')
          ..write(')'))
        .toString();
  }
}

class CardmarketPrices extends Table
    with TableInfo<CardmarketPrices, CardmarketPrice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  CardmarketPrices(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cardmarketIdMeta = const VerificationMeta(
    'cardmarketId',
  );
  late final GeneratedColumn<int> cardmarketId = GeneratedColumn<int>(
    'cardmarket_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _trendMeta = const VerificationMeta('trend');
  late final GeneratedColumn<int> trend = GeneratedColumn<int>(
    'trend',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _trendFoilMeta = const VerificationMeta(
    'trendFoil',
  );
  late final GeneratedColumn<int> trendFoil = GeneratedColumn<int>(
    'trend_foil',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _lowMeta = const VerificationMeta('low');
  late final GeneratedColumn<int> low = GeneratedColumn<int>(
    'low',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _lowFoilMeta = const VerificationMeta(
    'lowFoil',
  );
  late final GeneratedColumn<int> lowFoil = GeneratedColumn<int>(
    'low_foil',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    cardmarketId,
    trend,
    trendFoil,
    low,
    lowFoil,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cardmarket_prices';
  @override
  VerificationContext validateIntegrity(
    Insertable<CardmarketPrice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('cardmarket_id')) {
      context.handle(
        _cardmarketIdMeta,
        cardmarketId.isAcceptableOrUnknown(
          data['cardmarket_id']!,
          _cardmarketIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cardmarketIdMeta);
    }
    if (data.containsKey('trend')) {
      context.handle(
        _trendMeta,
        trend.isAcceptableOrUnknown(data['trend']!, _trendMeta),
      );
    }
    if (data.containsKey('trend_foil')) {
      context.handle(
        _trendFoilMeta,
        trendFoil.isAcceptableOrUnknown(data['trend_foil']!, _trendFoilMeta),
      );
    }
    if (data.containsKey('low')) {
      context.handle(
        _lowMeta,
        low.isAcceptableOrUnknown(data['low']!, _lowMeta),
      );
    }
    if (data.containsKey('low_foil')) {
      context.handle(
        _lowFoilMeta,
        lowFoil.isAcceptableOrUnknown(data['low_foil']!, _lowFoilMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cardmarketId};
  @override
  CardmarketPrice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CardmarketPrice(
      cardmarketId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cardmarket_id'],
      )!,
      trend: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trend'],
      ),
      trendFoil: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trend_foil'],
      ),
      low: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}low'],
      ),
      lowFoil: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}low_foil'],
      ),
    );
  }

  @override
  CardmarketPrices createAlias(String alias) {
    return CardmarketPrices(attachedDatabase, alias);
  }

  @override
  bool get withoutRowId => true;
  @override
  bool get dontWriteConstraints => true;
}

class CardmarketPrice extends DataClass implements Insertable<CardmarketPrice> {
  final int cardmarketId;
  final int? trend;
  final int? trendFoil;
  final int? low;
  final int? lowFoil;
  const CardmarketPrice({
    required this.cardmarketId,
    this.trend,
    this.trendFoil,
    this.low,
    this.lowFoil,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['cardmarket_id'] = Variable<int>(cardmarketId);
    if (!nullToAbsent || trend != null) {
      map['trend'] = Variable<int>(trend);
    }
    if (!nullToAbsent || trendFoil != null) {
      map['trend_foil'] = Variable<int>(trendFoil);
    }
    if (!nullToAbsent || low != null) {
      map['low'] = Variable<int>(low);
    }
    if (!nullToAbsent || lowFoil != null) {
      map['low_foil'] = Variable<int>(lowFoil);
    }
    return map;
  }

  CardmarketPricesCompanion toCompanion(bool nullToAbsent) {
    return CardmarketPricesCompanion(
      cardmarketId: Value(cardmarketId),
      trend: trend == null && nullToAbsent
          ? const Value.absent()
          : Value(trend),
      trendFoil: trendFoil == null && nullToAbsent
          ? const Value.absent()
          : Value(trendFoil),
      low: low == null && nullToAbsent ? const Value.absent() : Value(low),
      lowFoil: lowFoil == null && nullToAbsent
          ? const Value.absent()
          : Value(lowFoil),
    );
  }

  factory CardmarketPrice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CardmarketPrice(
      cardmarketId: serializer.fromJson<int>(json['cardmarket_id']),
      trend: serializer.fromJson<int?>(json['trend']),
      trendFoil: serializer.fromJson<int?>(json['trend_foil']),
      low: serializer.fromJson<int?>(json['low']),
      lowFoil: serializer.fromJson<int?>(json['low_foil']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cardmarket_id': serializer.toJson<int>(cardmarketId),
      'trend': serializer.toJson<int?>(trend),
      'trend_foil': serializer.toJson<int?>(trendFoil),
      'low': serializer.toJson<int?>(low),
      'low_foil': serializer.toJson<int?>(lowFoil),
    };
  }

  CardmarketPrice copyWith({
    int? cardmarketId,
    Value<int?> trend = const Value.absent(),
    Value<int?> trendFoil = const Value.absent(),
    Value<int?> low = const Value.absent(),
    Value<int?> lowFoil = const Value.absent(),
  }) => CardmarketPrice(
    cardmarketId: cardmarketId ?? this.cardmarketId,
    trend: trend.present ? trend.value : this.trend,
    trendFoil: trendFoil.present ? trendFoil.value : this.trendFoil,
    low: low.present ? low.value : this.low,
    lowFoil: lowFoil.present ? lowFoil.value : this.lowFoil,
  );
  CardmarketPrice copyWithCompanion(CardmarketPricesCompanion data) {
    return CardmarketPrice(
      cardmarketId: data.cardmarketId.present
          ? data.cardmarketId.value
          : this.cardmarketId,
      trend: data.trend.present ? data.trend.value : this.trend,
      trendFoil: data.trendFoil.present ? data.trendFoil.value : this.trendFoil,
      low: data.low.present ? data.low.value : this.low,
      lowFoil: data.lowFoil.present ? data.lowFoil.value : this.lowFoil,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CardmarketPrice(')
          ..write('cardmarketId: $cardmarketId, ')
          ..write('trend: $trend, ')
          ..write('trendFoil: $trendFoil, ')
          ..write('low: $low, ')
          ..write('lowFoil: $lowFoil')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cardmarketId, trend, trendFoil, low, lowFoil);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CardmarketPrice &&
          other.cardmarketId == this.cardmarketId &&
          other.trend == this.trend &&
          other.trendFoil == this.trendFoil &&
          other.low == this.low &&
          other.lowFoil == this.lowFoil);
}

class CardmarketPricesCompanion extends UpdateCompanion<CardmarketPrice> {
  final Value<int> cardmarketId;
  final Value<int?> trend;
  final Value<int?> trendFoil;
  final Value<int?> low;
  final Value<int?> lowFoil;
  const CardmarketPricesCompanion({
    this.cardmarketId = const Value.absent(),
    this.trend = const Value.absent(),
    this.trendFoil = const Value.absent(),
    this.low = const Value.absent(),
    this.lowFoil = const Value.absent(),
  });
  CardmarketPricesCompanion.insert({
    required int cardmarketId,
    this.trend = const Value.absent(),
    this.trendFoil = const Value.absent(),
    this.low = const Value.absent(),
    this.lowFoil = const Value.absent(),
  }) : cardmarketId = Value(cardmarketId);
  static Insertable<CardmarketPrice> custom({
    Expression<int>? cardmarketId,
    Expression<int>? trend,
    Expression<int>? trendFoil,
    Expression<int>? low,
    Expression<int>? lowFoil,
  }) {
    return RawValuesInsertable({
      if (cardmarketId != null) 'cardmarket_id': cardmarketId,
      if (trend != null) 'trend': trend,
      if (trendFoil != null) 'trend_foil': trendFoil,
      if (low != null) 'low': low,
      if (lowFoil != null) 'low_foil': lowFoil,
    });
  }

  CardmarketPricesCompanion copyWith({
    Value<int>? cardmarketId,
    Value<int?>? trend,
    Value<int?>? trendFoil,
    Value<int?>? low,
    Value<int?>? lowFoil,
  }) {
    return CardmarketPricesCompanion(
      cardmarketId: cardmarketId ?? this.cardmarketId,
      trend: trend ?? this.trend,
      trendFoil: trendFoil ?? this.trendFoil,
      low: low ?? this.low,
      lowFoil: lowFoil ?? this.lowFoil,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cardmarketId.present) {
      map['cardmarket_id'] = Variable<int>(cardmarketId.value);
    }
    if (trend.present) {
      map['trend'] = Variable<int>(trend.value);
    }
    if (trendFoil.present) {
      map['trend_foil'] = Variable<int>(trendFoil.value);
    }
    if (low.present) {
      map['low'] = Variable<int>(low.value);
    }
    if (lowFoil.present) {
      map['low_foil'] = Variable<int>(lowFoil.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CardmarketPricesCompanion(')
          ..write('cardmarketId: $cardmarketId, ')
          ..write('trend: $trend, ')
          ..write('trendFoil: $trendFoil, ')
          ..write('low: $low, ')
          ..write('lowFoil: $lowFoil')
          ..write(')'))
        .toString();
  }
}

class Rulings extends Table with TableInfo<Rulings, Ruling> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Rulings(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _oracleIdMeta = const VerificationMeta(
    'oracleId',
  );
  late final GeneratedColumn<String> oracleId = GeneratedColumn<String>(
    'oracle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _publishedAtMeta = const VerificationMeta(
    'publishedAt',
  );
  late final GeneratedColumn<String> publishedAt = GeneratedColumn<String>(
    'published_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _commentMeta = const VerificationMeta(
    'comment',
  );
  late final GeneratedColumn<String> comment = GeneratedColumn<String>(
    'comment',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    oracleId,
    source,
    publishedAt,
    comment,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rulings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Ruling> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('oracle_id')) {
      context.handle(
        _oracleIdMeta,
        oracleId.isAcceptableOrUnknown(data['oracle_id']!, _oracleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_oracleIdMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('published_at')) {
      context.handle(
        _publishedAtMeta,
        publishedAt.isAcceptableOrUnknown(
          data['published_at']!,
          _publishedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_publishedAtMeta);
    }
    if (data.containsKey('comment')) {
      context.handle(
        _commentMeta,
        comment.isAcceptableOrUnknown(data['comment']!, _commentMeta),
      );
    } else if (isInserting) {
      context.missing(_commentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Ruling map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ruling(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      oracleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oracle_id'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      publishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}published_at'],
      )!,
      comment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comment'],
      )!,
    );
  }

  @override
  Rulings createAlias(String alias) {
    return Rulings(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class Ruling extends DataClass implements Insertable<Ruling> {
  final int id;
  final String oracleId;
  final String source;
  final String publishedAt;
  final String comment;
  const Ruling({
    required this.id,
    required this.oracleId,
    required this.source,
    required this.publishedAt,
    required this.comment,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['oracle_id'] = Variable<String>(oracleId);
    map['source'] = Variable<String>(source);
    map['published_at'] = Variable<String>(publishedAt);
    map['comment'] = Variable<String>(comment);
    return map;
  }

  RulingsCompanion toCompanion(bool nullToAbsent) {
    return RulingsCompanion(
      id: Value(id),
      oracleId: Value(oracleId),
      source: Value(source),
      publishedAt: Value(publishedAt),
      comment: Value(comment),
    );
  }

  factory Ruling.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ruling(
      id: serializer.fromJson<int>(json['id']),
      oracleId: serializer.fromJson<String>(json['oracle_id']),
      source: serializer.fromJson<String>(json['source']),
      publishedAt: serializer.fromJson<String>(json['published_at']),
      comment: serializer.fromJson<String>(json['comment']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'oracle_id': serializer.toJson<String>(oracleId),
      'source': serializer.toJson<String>(source),
      'published_at': serializer.toJson<String>(publishedAt),
      'comment': serializer.toJson<String>(comment),
    };
  }

  Ruling copyWith({
    int? id,
    String? oracleId,
    String? source,
    String? publishedAt,
    String? comment,
  }) => Ruling(
    id: id ?? this.id,
    oracleId: oracleId ?? this.oracleId,
    source: source ?? this.source,
    publishedAt: publishedAt ?? this.publishedAt,
    comment: comment ?? this.comment,
  );
  Ruling copyWithCompanion(RulingsCompanion data) {
    return Ruling(
      id: data.id.present ? data.id.value : this.id,
      oracleId: data.oracleId.present ? data.oracleId.value : this.oracleId,
      source: data.source.present ? data.source.value : this.source,
      publishedAt: data.publishedAt.present
          ? data.publishedAt.value
          : this.publishedAt,
      comment: data.comment.present ? data.comment.value : this.comment,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Ruling(')
          ..write('id: $id, ')
          ..write('oracleId: $oracleId, ')
          ..write('source: $source, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('comment: $comment')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, oracleId, source, publishedAt, comment);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ruling &&
          other.id == this.id &&
          other.oracleId == this.oracleId &&
          other.source == this.source &&
          other.publishedAt == this.publishedAt &&
          other.comment == this.comment);
}

class RulingsCompanion extends UpdateCompanion<Ruling> {
  final Value<int> id;
  final Value<String> oracleId;
  final Value<String> source;
  final Value<String> publishedAt;
  final Value<String> comment;
  const RulingsCompanion({
    this.id = const Value.absent(),
    this.oracleId = const Value.absent(),
    this.source = const Value.absent(),
    this.publishedAt = const Value.absent(),
    this.comment = const Value.absent(),
  });
  RulingsCompanion.insert({
    this.id = const Value.absent(),
    required String oracleId,
    required String source,
    required String publishedAt,
    required String comment,
  }) : oracleId = Value(oracleId),
       source = Value(source),
       publishedAt = Value(publishedAt),
       comment = Value(comment);
  static Insertable<Ruling> custom({
    Expression<int>? id,
    Expression<String>? oracleId,
    Expression<String>? source,
    Expression<String>? publishedAt,
    Expression<String>? comment,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (oracleId != null) 'oracle_id': oracleId,
      if (source != null) 'source': source,
      if (publishedAt != null) 'published_at': publishedAt,
      if (comment != null) 'comment': comment,
    });
  }

  RulingsCompanion copyWith({
    Value<int>? id,
    Value<String>? oracleId,
    Value<String>? source,
    Value<String>? publishedAt,
    Value<String>? comment,
  }) {
    return RulingsCompanion(
      id: id ?? this.id,
      oracleId: oracleId ?? this.oracleId,
      source: source ?? this.source,
      publishedAt: publishedAt ?? this.publishedAt,
      comment: comment ?? this.comment,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (oracleId.present) {
      map['oracle_id'] = Variable<String>(oracleId.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (publishedAt.present) {
      map['published_at'] = Variable<String>(publishedAt.value);
    }
    if (comment.present) {
      map['comment'] = Variable<String>(comment.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RulingsCompanion(')
          ..write('id: $id, ')
          ..write('oracleId: $oracleId, ')
          ..write('source: $source, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('comment: $comment')
          ..write(')'))
        .toString();
  }
}

class OracleSearch extends Table
    with
        TableInfo<OracleSearch, OracleSearchData>,
        VirtualTableInfo<OracleSearch, OracleSearchData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  OracleSearch(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: '',
  );
  static const VerificationMeta _typeLineMeta = const VerificationMeta(
    'typeLine',
  );
  late final GeneratedColumn<String> typeLine = GeneratedColumn<String>(
    'type_line',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: '',
  );
  static const VerificationMeta _oracleTextMeta = const VerificationMeta(
    'oracleText',
  );
  late final GeneratedColumn<String> oracleText = GeneratedColumn<String>(
    'oracle_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [name, typeLine, oracleText];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'oracle_search';
  @override
  VerificationContext validateIntegrity(
    Insertable<OracleSearchData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type_line')) {
      context.handle(
        _typeLineMeta,
        typeLine.isAcceptableOrUnknown(data['type_line']!, _typeLineMeta),
      );
    } else if (isInserting) {
      context.missing(_typeLineMeta);
    }
    if (data.containsKey('oracle_text')) {
      context.handle(
        _oracleTextMeta,
        oracleText.isAcceptableOrUnknown(data['oracle_text']!, _oracleTextMeta),
      );
    } else if (isInserting) {
      context.missing(_oracleTextMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  OracleSearchData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OracleSearchData(
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      typeLine: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_line'],
      )!,
      oracleText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oracle_text'],
      )!,
    );
  }

  @override
  OracleSearch createAlias(String alias) {
    return OracleSearch(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
  @override
  String get moduleAndArgs =>
      'fts5(name, type_line, oracle_text, content = \'oracle_cards\', content_rowid = \'id\', tokenize = \'unicode61 remove_diacritics 2\')';
}

class OracleSearchData extends DataClass
    implements Insertable<OracleSearchData> {
  final String name;
  final String typeLine;
  final String oracleText;
  const OracleSearchData({
    required this.name,
    required this.typeLine,
    required this.oracleText,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['name'] = Variable<String>(name);
    map['type_line'] = Variable<String>(typeLine);
    map['oracle_text'] = Variable<String>(oracleText);
    return map;
  }

  OracleSearchCompanion toCompanion(bool nullToAbsent) {
    return OracleSearchCompanion(
      name: Value(name),
      typeLine: Value(typeLine),
      oracleText: Value(oracleText),
    );
  }

  factory OracleSearchData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OracleSearchData(
      name: serializer.fromJson<String>(json['name']),
      typeLine: serializer.fromJson<String>(json['type_line']),
      oracleText: serializer.fromJson<String>(json['oracle_text']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'name': serializer.toJson<String>(name),
      'type_line': serializer.toJson<String>(typeLine),
      'oracle_text': serializer.toJson<String>(oracleText),
    };
  }

  OracleSearchData copyWith({
    String? name,
    String? typeLine,
    String? oracleText,
  }) => OracleSearchData(
    name: name ?? this.name,
    typeLine: typeLine ?? this.typeLine,
    oracleText: oracleText ?? this.oracleText,
  );
  OracleSearchData copyWithCompanion(OracleSearchCompanion data) {
    return OracleSearchData(
      name: data.name.present ? data.name.value : this.name,
      typeLine: data.typeLine.present ? data.typeLine.value : this.typeLine,
      oracleText: data.oracleText.present
          ? data.oracleText.value
          : this.oracleText,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OracleSearchData(')
          ..write('name: $name, ')
          ..write('typeLine: $typeLine, ')
          ..write('oracleText: $oracleText')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(name, typeLine, oracleText);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OracleSearchData &&
          other.name == this.name &&
          other.typeLine == this.typeLine &&
          other.oracleText == this.oracleText);
}

class OracleSearchCompanion extends UpdateCompanion<OracleSearchData> {
  final Value<String> name;
  final Value<String> typeLine;
  final Value<String> oracleText;
  final Value<int> rowid;
  const OracleSearchCompanion({
    this.name = const Value.absent(),
    this.typeLine = const Value.absent(),
    this.oracleText = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OracleSearchCompanion.insert({
    required String name,
    required String typeLine,
    required String oracleText,
    this.rowid = const Value.absent(),
  }) : name = Value(name),
       typeLine = Value(typeLine),
       oracleText = Value(oracleText);
  static Insertable<OracleSearchData> custom({
    Expression<String>? name,
    Expression<String>? typeLine,
    Expression<String>? oracleText,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (name != null) 'name': name,
      if (typeLine != null) 'type_line': typeLine,
      if (oracleText != null) 'oracle_text': oracleText,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OracleSearchCompanion copyWith({
    Value<String>? name,
    Value<String>? typeLine,
    Value<String>? oracleText,
    Value<int>? rowid,
  }) {
    return OracleSearchCompanion(
      name: name ?? this.name,
      typeLine: typeLine ?? this.typeLine,
      oracleText: oracleText ?? this.oracleText,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (typeLine.present) {
      map['type_line'] = Variable<String>(typeLine.value);
    }
    if (oracleText.present) {
      map['oracle_text'] = Variable<String>(oracleText.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OracleSearchCompanion(')
          ..write('name: $name, ')
          ..write('typeLine: $typeLine, ')
          ..write('oracleText: $oracleText, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class PrintedSearch extends Table
    with
        TableInfo<PrintedSearch, PrintedSearchData>,
        VirtualTableInfo<PrintedSearch, PrintedSearchData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  PrintedSearch(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _printedNameMeta = const VerificationMeta(
    'printedName',
  );
  late final GeneratedColumn<String> printedName = GeneratedColumn<String>(
    'printed_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: '',
  );
  static const VerificationMeta _printedTypeLineMeta = const VerificationMeta(
    'printedTypeLine',
  );
  late final GeneratedColumn<String> printedTypeLine = GeneratedColumn<String>(
    'printed_type_line',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: '',
  );
  static const VerificationMeta _printedTextMeta = const VerificationMeta(
    'printedText',
  );
  late final GeneratedColumn<String> printedText = GeneratedColumn<String>(
    'printed_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    printedName,
    printedTypeLine,
    printedText,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'printed_search';
  @override
  VerificationContext validateIntegrity(
    Insertable<PrintedSearchData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('printed_name')) {
      context.handle(
        _printedNameMeta,
        printedName.isAcceptableOrUnknown(
          data['printed_name']!,
          _printedNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_printedNameMeta);
    }
    if (data.containsKey('printed_type_line')) {
      context.handle(
        _printedTypeLineMeta,
        printedTypeLine.isAcceptableOrUnknown(
          data['printed_type_line']!,
          _printedTypeLineMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_printedTypeLineMeta);
    }
    if (data.containsKey('printed_text')) {
      context.handle(
        _printedTextMeta,
        printedText.isAcceptableOrUnknown(
          data['printed_text']!,
          _printedTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_printedTextMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  PrintedSearchData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrintedSearchData(
      printedName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}printed_name'],
      )!,
      printedTypeLine: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}printed_type_line'],
      )!,
      printedText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}printed_text'],
      )!,
    );
  }

  @override
  PrintedSearch createAlias(String alias) {
    return PrintedSearch(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
  @override
  String get moduleAndArgs =>
      'fts5(printed_name, printed_type_line, printed_text, content = \'printings\', content_rowid = \'id\', tokenize = \'unicode61 remove_diacritics 2\')';
}

class PrintedSearchData extends DataClass
    implements Insertable<PrintedSearchData> {
  final String printedName;
  final String printedTypeLine;
  final String printedText;
  const PrintedSearchData({
    required this.printedName,
    required this.printedTypeLine,
    required this.printedText,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['printed_name'] = Variable<String>(printedName);
    map['printed_type_line'] = Variable<String>(printedTypeLine);
    map['printed_text'] = Variable<String>(printedText);
    return map;
  }

  PrintedSearchCompanion toCompanion(bool nullToAbsent) {
    return PrintedSearchCompanion(
      printedName: Value(printedName),
      printedTypeLine: Value(printedTypeLine),
      printedText: Value(printedText),
    );
  }

  factory PrintedSearchData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrintedSearchData(
      printedName: serializer.fromJson<String>(json['printed_name']),
      printedTypeLine: serializer.fromJson<String>(json['printed_type_line']),
      printedText: serializer.fromJson<String>(json['printed_text']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'printed_name': serializer.toJson<String>(printedName),
      'printed_type_line': serializer.toJson<String>(printedTypeLine),
      'printed_text': serializer.toJson<String>(printedText),
    };
  }

  PrintedSearchData copyWith({
    String? printedName,
    String? printedTypeLine,
    String? printedText,
  }) => PrintedSearchData(
    printedName: printedName ?? this.printedName,
    printedTypeLine: printedTypeLine ?? this.printedTypeLine,
    printedText: printedText ?? this.printedText,
  );
  PrintedSearchData copyWithCompanion(PrintedSearchCompanion data) {
    return PrintedSearchData(
      printedName: data.printedName.present
          ? data.printedName.value
          : this.printedName,
      printedTypeLine: data.printedTypeLine.present
          ? data.printedTypeLine.value
          : this.printedTypeLine,
      printedText: data.printedText.present
          ? data.printedText.value
          : this.printedText,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrintedSearchData(')
          ..write('printedName: $printedName, ')
          ..write('printedTypeLine: $printedTypeLine, ')
          ..write('printedText: $printedText')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(printedName, printedTypeLine, printedText);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrintedSearchData &&
          other.printedName == this.printedName &&
          other.printedTypeLine == this.printedTypeLine &&
          other.printedText == this.printedText);
}

class PrintedSearchCompanion extends UpdateCompanion<PrintedSearchData> {
  final Value<String> printedName;
  final Value<String> printedTypeLine;
  final Value<String> printedText;
  final Value<int> rowid;
  const PrintedSearchCompanion({
    this.printedName = const Value.absent(),
    this.printedTypeLine = const Value.absent(),
    this.printedText = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrintedSearchCompanion.insert({
    required String printedName,
    required String printedTypeLine,
    required String printedText,
    this.rowid = const Value.absent(),
  }) : printedName = Value(printedName),
       printedTypeLine = Value(printedTypeLine),
       printedText = Value(printedText);
  static Insertable<PrintedSearchData> custom({
    Expression<String>? printedName,
    Expression<String>? printedTypeLine,
    Expression<String>? printedText,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (printedName != null) 'printed_name': printedName,
      if (printedTypeLine != null) 'printed_type_line': printedTypeLine,
      if (printedText != null) 'printed_text': printedText,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrintedSearchCompanion copyWith({
    Value<String>? printedName,
    Value<String>? printedTypeLine,
    Value<String>? printedText,
    Value<int>? rowid,
  }) {
    return PrintedSearchCompanion(
      printedName: printedName ?? this.printedName,
      printedTypeLine: printedTypeLine ?? this.printedTypeLine,
      printedText: printedText ?? this.printedText,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (printedName.present) {
      map['printed_name'] = Variable<String>(printedName.value);
    }
    if (printedTypeLine.present) {
      map['printed_type_line'] = Variable<String>(printedTypeLine.value);
    }
    if (printedText.present) {
      map['printed_text'] = Variable<String>(printedText.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrintedSearchCompanion(')
          ..write('printedName: $printedName, ')
          ..write('printedTypeLine: $printedTypeLine, ')
          ..write('printedText: $printedText, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$CardDatabase extends GeneratedDatabase {
  _$CardDatabase(QueryExecutor e) : super(e);
  $CardDatabaseManager get managers => $CardDatabaseManager(this);
  late final DbMeta dbMeta = DbMeta(this);
  late final Sets sets = Sets(this);
  late final OracleCards oracleCards = OracleCards(this);
  late final Printings printings = Printings(this);
  late final Index printingsOracleId = Index(
    'printings_oracle_id',
    'CREATE INDEX printings_oracle_id ON printings (oracle_id)',
  );
  late final Index printingsSetNumberLang = Index(
    'printings_set_number_lang',
    'CREATE INDEX printings_set_number_lang ON printings (set_code, collector_number, lang)',
  );
  late final Prices prices = Prices(this);
  late final CardmarketPrices cardmarketPrices = CardmarketPrices(this);
  late final Rulings rulings = Rulings(this);
  late final Index rulingsOracleId = Index(
    'rulings_oracle_id',
    'CREATE INDEX rulings_oracle_id ON rulings (oracle_id)',
  );
  late final OracleSearch oracleSearch = OracleSearch(this);
  late final PrintedSearch printedSearch = PrintedSearch(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    dbMeta,
    sets,
    oracleCards,
    printings,
    printingsOracleId,
    printingsSetNumberLang,
    prices,
    cardmarketPrices,
    rulings,
    rulingsOracleId,
    oracleSearch,
    printedSearch,
  ];
}

typedef $DbMetaCreateCompanionBuilder = DbMetaCompanion Function({
  required String key,
  required String value,
});
typedef $DbMetaUpdateCompanionBuilder = DbMetaCompanion Function({
  Value<String> key,
  Value<String> value,
});

class $DbMetaFilterComposer extends Composer<_$CardDatabase, DbMeta> {
  $DbMetaFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $DbMetaOrderingComposer extends Composer<_$CardDatabase, DbMeta> {
  $DbMetaOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $DbMetaAnnotationComposer extends Composer<_$CardDatabase, DbMeta> {
  $DbMetaAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $DbMetaTableManager
    extends
        RootTableManager<
          _$CardDatabase,
          DbMeta,
          DbMetaEntry,
          $DbMetaFilterComposer,
          $DbMetaOrderingComposer,
          $DbMetaAnnotationComposer,
          $DbMetaCreateCompanionBuilder,
          $DbMetaUpdateCompanionBuilder,
          (DbMetaEntry, BaseReferences<_$CardDatabase, DbMeta, DbMetaEntry>),
          DbMetaEntry,
          PrefetchHooks Function()
        > {
  $DbMetaTableManager(_$CardDatabase db, DbMeta table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $DbMetaFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $DbMetaOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $DbMetaAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
          }) => DbMetaCompanion(key: key, value: value),
          createCompanionCallback: ({
            required String key,
            required String value,
          }) => DbMetaCompanion.insert(key: key, value: value),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<DbMeta, DbMetaEntry>(table),
                  BaseReferences<_$CardDatabase, DbMeta, DbMetaEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $DbMetaProcessedTableManager =
    ProcessedTableManager<
      _$CardDatabase,
      DbMeta,
      DbMetaEntry,
      $DbMetaFilterComposer,
      $DbMetaOrderingComposer,
      $DbMetaAnnotationComposer,
      $DbMetaCreateCompanionBuilder,
      $DbMetaUpdateCompanionBuilder,
      (DbMetaEntry, BaseReferences<_$CardDatabase, DbMeta, DbMetaEntry>),
      DbMetaEntry,
      PrefetchHooks Function()
    >;
typedef $SetsCreateCompanionBuilder = SetsCompanion Function({
  required String code,
  required String name,
  required String setType,
  Value<String?> releasedAt,
});
typedef $SetsUpdateCompanionBuilder = SetsCompanion Function({
  Value<String> code,
  Value<String> name,
  Value<String> setType,
  Value<String?> releasedAt,
});

final class $SetsReferences
    extends BaseReferences<_$CardDatabase, Sets, CardSet> {
  $SetsReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<Printings, List<Printing>> _printingsRefsTable(
    _$CardDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.printings,
    aliasName: 'sets__code__printings__set_code',
  );

  $PrintingsProcessedTableManager get printingsRefs {
    final manager = $PrintingsTableManager(
      $_db,
      $_db.printings,
    ).filter((f) => f.setCode.code.sqlEquals($_itemColumn<String>('code')!));

    final cache = $_typedResult.readTableOrNull(_printingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $SetsFilterComposer extends Composer<_$CardDatabase, Sets> {
  $SetsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setType => $composableBuilder(
    column: $table.setType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get releasedAt => $composableBuilder(
    column: $table.releasedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> printingsRefs(
    Expression<bool> Function($PrintingsFilterComposer f) f,
  ) {
    final $PrintingsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.code,
      referencedTable: $db.printings,
      getReferencedColumn: (t) => t.setCode,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $PrintingsFilterComposer(
            $db: $db,
            $table: $db.printings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $SetsOrderingComposer extends Composer<_$CardDatabase, Sets> {
  $SetsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setType => $composableBuilder(
    column: $table.setType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get releasedAt => $composableBuilder(
    column: $table.releasedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $SetsAnnotationComposer extends Composer<_$CardDatabase, Sets> {
  $SetsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get setType =>
      $composableBuilder(column: $table.setType, builder: (column) => column);

  GeneratedColumn<String> get releasedAt => $composableBuilder(
    column: $table.releasedAt,
    builder: (column) => column,
  );

  Expression<T> printingsRefs<T extends Object>(
    Expression<T> Function($PrintingsAnnotationComposer a) f,
  ) {
    final $PrintingsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.code,
      referencedTable: $db.printings,
      getReferencedColumn: (t) => t.setCode,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $PrintingsAnnotationComposer(
            $db: $db,
            $table: $db.printings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $SetsTableManager
    extends
        RootTableManager<
          _$CardDatabase,
          Sets,
          CardSet,
          $SetsFilterComposer,
          $SetsOrderingComposer,
          $SetsAnnotationComposer,
          $SetsCreateCompanionBuilder,
          $SetsUpdateCompanionBuilder,
          (CardSet, $SetsReferences),
          CardSet,
          PrefetchHooks Function({bool printingsRefs})
        > {
  $SetsTableManager(_$CardDatabase db, Sets table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $SetsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $SetsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $SetsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> setType = const Value.absent(),
                Value<String?> releasedAt = const Value.absent(),
              }) => SetsCompanion(
                code: code,
                name: name,
                setType: setType,
                releasedAt: releasedAt,
              ),
          createCompanionCallback:
              ({
                required String code,
                required String name,
                required String setType,
                Value<String?> releasedAt = const Value.absent(),
              }) => SetsCompanion.insert(
                code: code,
                name: name,
                setType: setType,
                releasedAt: releasedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Sets, CardSet>(table),
                  $SetsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({printingsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (printingsRefs) db.printings],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (printingsRefs)
                    await $_getPrefetchedDataByColumns<
                      CardSet,
                      Sets,
                      Printing,
                      Printings
                    >(
                      currentTable: table,
                      referencedTable: $SetsReferences._printingsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $SetsReferences(db, table, p0).printingsRefs,
                      currentColumn: 'code',
                      referencedColumn: 'set_code',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $SetsProcessedTableManager =
    ProcessedTableManager<
      _$CardDatabase,
      Sets,
      CardSet,
      $SetsFilterComposer,
      $SetsOrderingComposer,
      $SetsAnnotationComposer,
      $SetsCreateCompanionBuilder,
      $SetsUpdateCompanionBuilder,
      (CardSet, $SetsReferences),
      CardSet,
      PrefetchHooks Function({bool printingsRefs})
    >;
typedef $OracleCardsCreateCompanionBuilder = OracleCardsCompanion Function({
  Value<int> id,
  required String oracleId,
  required String name,
  required String layout,
  Value<String?> manaCost,
  required double cmc,
  required String typeLine,
  Value<String?> oracleText,
  required int colors,
  required int colorIdentity,
  required String keywords,
  required String legalities,
  Value<String?> power,
  Value<String?> toughness,
  Value<String?> loyalty,
  Value<String?> defense,
  Value<String?> faces,
  required bool isExtra,
  required bool reserved,
  required bool gameChanger,
});
typedef $OracleCardsUpdateCompanionBuilder = OracleCardsCompanion Function({
  Value<int> id,
  Value<String> oracleId,
  Value<String> name,
  Value<String> layout,
  Value<String?> manaCost,
  Value<double> cmc,
  Value<String> typeLine,
  Value<String?> oracleText,
  Value<int> colors,
  Value<int> colorIdentity,
  Value<String> keywords,
  Value<String> legalities,
  Value<String?> power,
  Value<String?> toughness,
  Value<String?> loyalty,
  Value<String?> defense,
  Value<String?> faces,
  Value<bool> isExtra,
  Value<bool> reserved,
  Value<bool> gameChanger,
});

final class $OracleCardsReferences
    extends BaseReferences<_$CardDatabase, OracleCards, OracleCard> {
  $OracleCardsReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<Printings, List<Printing>> _printingsRefsTable(
    _$CardDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.printings,
    aliasName: 'oracle_cards__oracle_id__printings__oracle_id',
  );

  $PrintingsProcessedTableManager get printingsRefs {
    final manager = $PrintingsTableManager($_db, $_db.printings).filter(
      (f) => f.oracleId.oracleId.sqlEquals($_itemColumn<String>('oracle_id')!),
    );

    final cache = $_typedResult.readTableOrNull(_printingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $OracleCardsFilterComposer extends Composer<_$CardDatabase, OracleCards> {
  $OracleCardsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oracleId => $composableBuilder(
    column: $table.oracleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get layout => $composableBuilder(
    column: $table.layout,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manaCost => $composableBuilder(
    column: $table.manaCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cmc => $composableBuilder(
    column: $table.cmc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeLine => $composableBuilder(
    column: $table.typeLine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oracleText => $composableBuilder(
    column: $table.oracleText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colors => $composableBuilder(
    column: $table.colors,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorIdentity => $composableBuilder(
    column: $table.colorIdentity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keywords => $composableBuilder(
    column: $table.keywords,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get legalities => $composableBuilder(
    column: $table.legalities,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get power => $composableBuilder(
    column: $table.power,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toughness => $composableBuilder(
    column: $table.toughness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loyalty => $composableBuilder(
    column: $table.loyalty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defense => $composableBuilder(
    column: $table.defense,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get faces => $composableBuilder(
    column: $table.faces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isExtra => $composableBuilder(
    column: $table.isExtra,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reserved => $composableBuilder(
    column: $table.reserved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get gameChanger => $composableBuilder(
    column: $table.gameChanger,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> printingsRefs(
    Expression<bool> Function($PrintingsFilterComposer f) f,
  ) {
    final $PrintingsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.oracleId,
      referencedTable: $db.printings,
      getReferencedColumn: (t) => t.oracleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $PrintingsFilterComposer(
            $db: $db,
            $table: $db.printings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $OracleCardsOrderingComposer
    extends Composer<_$CardDatabase, OracleCards> {
  $OracleCardsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oracleId => $composableBuilder(
    column: $table.oracleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get layout => $composableBuilder(
    column: $table.layout,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manaCost => $composableBuilder(
    column: $table.manaCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cmc => $composableBuilder(
    column: $table.cmc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeLine => $composableBuilder(
    column: $table.typeLine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oracleText => $composableBuilder(
    column: $table.oracleText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colors => $composableBuilder(
    column: $table.colors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorIdentity => $composableBuilder(
    column: $table.colorIdentity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keywords => $composableBuilder(
    column: $table.keywords,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get legalities => $composableBuilder(
    column: $table.legalities,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get power => $composableBuilder(
    column: $table.power,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toughness => $composableBuilder(
    column: $table.toughness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loyalty => $composableBuilder(
    column: $table.loyalty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defense => $composableBuilder(
    column: $table.defense,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get faces => $composableBuilder(
    column: $table.faces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isExtra => $composableBuilder(
    column: $table.isExtra,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reserved => $composableBuilder(
    column: $table.reserved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get gameChanger => $composableBuilder(
    column: $table.gameChanger,
    builder: (column) => ColumnOrderings(column),
  );
}

class $OracleCardsAnnotationComposer
    extends Composer<_$CardDatabase, OracleCards> {
  $OracleCardsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get oracleId =>
      $composableBuilder(column: $table.oracleId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get layout =>
      $composableBuilder(column: $table.layout, builder: (column) => column);

  GeneratedColumn<String> get manaCost =>
      $composableBuilder(column: $table.manaCost, builder: (column) => column);

  GeneratedColumn<double> get cmc =>
      $composableBuilder(column: $table.cmc, builder: (column) => column);

  GeneratedColumn<String> get typeLine =>
      $composableBuilder(column: $table.typeLine, builder: (column) => column);

  GeneratedColumn<String> get oracleText => $composableBuilder(
    column: $table.oracleText,
    builder: (column) => column,
  );

  GeneratedColumn<int> get colors =>
      $composableBuilder(column: $table.colors, builder: (column) => column);

  GeneratedColumn<int> get colorIdentity => $composableBuilder(
    column: $table.colorIdentity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get keywords =>
      $composableBuilder(column: $table.keywords, builder: (column) => column);

  GeneratedColumn<String> get legalities => $composableBuilder(
    column: $table.legalities,
    builder: (column) => column,
  );

  GeneratedColumn<String> get power =>
      $composableBuilder(column: $table.power, builder: (column) => column);

  GeneratedColumn<String> get toughness =>
      $composableBuilder(column: $table.toughness, builder: (column) => column);

  GeneratedColumn<String> get loyalty =>
      $composableBuilder(column: $table.loyalty, builder: (column) => column);

  GeneratedColumn<String> get defense =>
      $composableBuilder(column: $table.defense, builder: (column) => column);

  GeneratedColumn<String> get faces =>
      $composableBuilder(column: $table.faces, builder: (column) => column);

  GeneratedColumn<bool> get isExtra =>
      $composableBuilder(column: $table.isExtra, builder: (column) => column);

  GeneratedColumn<bool> get reserved =>
      $composableBuilder(column: $table.reserved, builder: (column) => column);

  GeneratedColumn<bool> get gameChanger => $composableBuilder(
    column: $table.gameChanger,
    builder: (column) => column,
  );

  Expression<T> printingsRefs<T extends Object>(
    Expression<T> Function($PrintingsAnnotationComposer a) f,
  ) {
    final $PrintingsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.oracleId,
      referencedTable: $db.printings,
      getReferencedColumn: (t) => t.oracleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $PrintingsAnnotationComposer(
            $db: $db,
            $table: $db.printings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $OracleCardsTableManager
    extends
        RootTableManager<
          _$CardDatabase,
          OracleCards,
          OracleCard,
          $OracleCardsFilterComposer,
          $OracleCardsOrderingComposer,
          $OracleCardsAnnotationComposer,
          $OracleCardsCreateCompanionBuilder,
          $OracleCardsUpdateCompanionBuilder,
          (OracleCard, $OracleCardsReferences),
          OracleCard,
          PrefetchHooks Function({bool printingsRefs})
        > {
  $OracleCardsTableManager(_$CardDatabase db, OracleCards table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $OracleCardsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $OracleCardsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $OracleCardsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> oracleId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> layout = const Value.absent(),
                Value<String?> manaCost = const Value.absent(),
                Value<double> cmc = const Value.absent(),
                Value<String> typeLine = const Value.absent(),
                Value<String?> oracleText = const Value.absent(),
                Value<int> colors = const Value.absent(),
                Value<int> colorIdentity = const Value.absent(),
                Value<String> keywords = const Value.absent(),
                Value<String> legalities = const Value.absent(),
                Value<String?> power = const Value.absent(),
                Value<String?> toughness = const Value.absent(),
                Value<String?> loyalty = const Value.absent(),
                Value<String?> defense = const Value.absent(),
                Value<String?> faces = const Value.absent(),
                Value<bool> isExtra = const Value.absent(),
                Value<bool> reserved = const Value.absent(),
                Value<bool> gameChanger = const Value.absent(),
              }) => OracleCardsCompanion(
                id: id,
                oracleId: oracleId,
                name: name,
                layout: layout,
                manaCost: manaCost,
                cmc: cmc,
                typeLine: typeLine,
                oracleText: oracleText,
                colors: colors,
                colorIdentity: colorIdentity,
                keywords: keywords,
                legalities: legalities,
                power: power,
                toughness: toughness,
                loyalty: loyalty,
                defense: defense,
                faces: faces,
                isExtra: isExtra,
                reserved: reserved,
                gameChanger: gameChanger,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String oracleId,
                required String name,
                required String layout,
                Value<String?> manaCost = const Value.absent(),
                required double cmc,
                required String typeLine,
                Value<String?> oracleText = const Value.absent(),
                required int colors,
                required int colorIdentity,
                required String keywords,
                required String legalities,
                Value<String?> power = const Value.absent(),
                Value<String?> toughness = const Value.absent(),
                Value<String?> loyalty = const Value.absent(),
                Value<String?> defense = const Value.absent(),
                Value<String?> faces = const Value.absent(),
                required bool isExtra,
                required bool reserved,
                required bool gameChanger,
              }) => OracleCardsCompanion.insert(
                id: id,
                oracleId: oracleId,
                name: name,
                layout: layout,
                manaCost: manaCost,
                cmc: cmc,
                typeLine: typeLine,
                oracleText: oracleText,
                colors: colors,
                colorIdentity: colorIdentity,
                keywords: keywords,
                legalities: legalities,
                power: power,
                toughness: toughness,
                loyalty: loyalty,
                defense: defense,
                faces: faces,
                isExtra: isExtra,
                reserved: reserved,
                gameChanger: gameChanger,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<OracleCards, OracleCard>(table),
                  $OracleCardsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({printingsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (printingsRefs) db.printings],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (printingsRefs)
                    await $_getPrefetchedDataByColumns<
                      OracleCard,
                      OracleCards,
                      Printing,
                      Printings
                    >(
                      currentTable: table,
                      referencedTable: $OracleCardsReferences
                          ._printingsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $OracleCardsReferences(db, table, p0).printingsRefs,
                      currentColumn: 'oracle_id',
                      referencedColumn: 'oracle_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $OracleCardsProcessedTableManager =
    ProcessedTableManager<
      _$CardDatabase,
      OracleCards,
      OracleCard,
      $OracleCardsFilterComposer,
      $OracleCardsOrderingComposer,
      $OracleCardsAnnotationComposer,
      $OracleCardsCreateCompanionBuilder,
      $OracleCardsUpdateCompanionBuilder,
      (OracleCard, $OracleCardsReferences),
      OracleCard,
      PrefetchHooks Function({bool printingsRefs})
    >;
typedef $PrintingsCreateCompanionBuilder = PrintingsCompanion Function({
  Value<int> id,
  required String scryfallId,
  required String oracleId,
  required String setCode,
  required String collectorNumber,
  required String lang,
  required String rarity,
  Value<String?> artist,
  required int finishes,
  required String releasedAt,
  required String imageStatus,
  Value<String?> imageUri,
  Value<String?> printedName,
  Value<String?> printedTypeLine,
  Value<String?> printedText,
  Value<String?> flavorText,
  Value<String?> faces,
  required String borderColor,
  required String frame,
  Value<String?> frameEffects,
  Value<String?> promoTypes,
  required bool fullArt,
  required bool promo,
  Value<int?> cardmarketId,
});
typedef $PrintingsUpdateCompanionBuilder = PrintingsCompanion Function({
  Value<int> id,
  Value<String> scryfallId,
  Value<String> oracleId,
  Value<String> setCode,
  Value<String> collectorNumber,
  Value<String> lang,
  Value<String> rarity,
  Value<String?> artist,
  Value<int> finishes,
  Value<String> releasedAt,
  Value<String> imageStatus,
  Value<String?> imageUri,
  Value<String?> printedName,
  Value<String?> printedTypeLine,
  Value<String?> printedText,
  Value<String?> flavorText,
  Value<String?> faces,
  Value<String> borderColor,
  Value<String> frame,
  Value<String?> frameEffects,
  Value<String?> promoTypes,
  Value<bool> fullArt,
  Value<bool> promo,
  Value<int?> cardmarketId,
});

final class $PrintingsReferences
    extends BaseReferences<_$CardDatabase, Printings, Printing> {
  $PrintingsReferences(super.$_db, super.$_table, super.$_typedResult);

  static OracleCards _oracleIdTable(_$CardDatabase db) => db.oracleCards
      .createAlias('printings__oracle_id__oracle_cards__oracle_id');

  $OracleCardsProcessedTableManager get oracleId {
    final $_column = $_itemColumn<String>('oracle_id')!;

    final manager = $OracleCardsTableManager(
      $_db,
      $_db.oracleCards,
    ).filter((f) => f.oracleId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_oracleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static Sets _setCodeTable(_$CardDatabase db) =>
      db.sets.createAlias('printings__set_code__sets__code');

  $SetsProcessedTableManager get setCode {
    final $_column = $_itemColumn<String>('set_code')!;

    final manager = $SetsTableManager(
      $_db,
      $_db.sets,
    ).filter((f) => f.code.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_setCodeTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $PrintingsFilterComposer extends Composer<_$CardDatabase, Printings> {
  $PrintingsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scryfallId => $composableBuilder(
    column: $table.scryfallId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get collectorNumber => $composableBuilder(
    column: $table.collectorNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rarity => $composableBuilder(
    column: $table.rarity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artist => $composableBuilder(
    column: $table.artist,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get finishes => $composableBuilder(
    column: $table.finishes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get releasedAt => $composableBuilder(
    column: $table.releasedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageStatus => $composableBuilder(
    column: $table.imageStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUri => $composableBuilder(
    column: $table.imageUri,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get printedName => $composableBuilder(
    column: $table.printedName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get printedTypeLine => $composableBuilder(
    column: $table.printedTypeLine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get printedText => $composableBuilder(
    column: $table.printedText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flavorText => $composableBuilder(
    column: $table.flavorText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get faces => $composableBuilder(
    column: $table.faces,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get borderColor => $composableBuilder(
    column: $table.borderColor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frame => $composableBuilder(
    column: $table.frame,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frameEffects => $composableBuilder(
    column: $table.frameEffects,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get promoTypes => $composableBuilder(
    column: $table.promoTypes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get fullArt => $composableBuilder(
    column: $table.fullArt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get promo => $composableBuilder(
    column: $table.promo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cardmarketId => $composableBuilder(
    column: $table.cardmarketId,
    builder: (column) => ColumnFilters(column),
  );

  $OracleCardsFilterComposer get oracleId {
    final $OracleCardsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.oracleId,
      referencedTable: $db.oracleCards,
      getReferencedColumn: (t) => t.oracleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $OracleCardsFilterComposer(
            $db: $db,
            $table: $db.oracleCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $SetsFilterComposer get setCode {
    final $SetsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.setCode,
      referencedTable: $db.sets,
      getReferencedColumn: (t) => t.code,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SetsFilterComposer(
            $db: $db,
            $table: $db.sets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $PrintingsOrderingComposer extends Composer<_$CardDatabase, Printings> {
  $PrintingsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scryfallId => $composableBuilder(
    column: $table.scryfallId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get collectorNumber => $composableBuilder(
    column: $table.collectorNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rarity => $composableBuilder(
    column: $table.rarity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artist => $composableBuilder(
    column: $table.artist,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get finishes => $composableBuilder(
    column: $table.finishes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get releasedAt => $composableBuilder(
    column: $table.releasedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageStatus => $composableBuilder(
    column: $table.imageStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUri => $composableBuilder(
    column: $table.imageUri,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get printedName => $composableBuilder(
    column: $table.printedName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get printedTypeLine => $composableBuilder(
    column: $table.printedTypeLine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get printedText => $composableBuilder(
    column: $table.printedText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flavorText => $composableBuilder(
    column: $table.flavorText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get faces => $composableBuilder(
    column: $table.faces,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get borderColor => $composableBuilder(
    column: $table.borderColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frame => $composableBuilder(
    column: $table.frame,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frameEffects => $composableBuilder(
    column: $table.frameEffects,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get promoTypes => $composableBuilder(
    column: $table.promoTypes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get fullArt => $composableBuilder(
    column: $table.fullArt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get promo => $composableBuilder(
    column: $table.promo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cardmarketId => $composableBuilder(
    column: $table.cardmarketId,
    builder: (column) => ColumnOrderings(column),
  );

  $OracleCardsOrderingComposer get oracleId {
    final $OracleCardsOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.oracleId,
      referencedTable: $db.oracleCards,
      getReferencedColumn: (t) => t.oracleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $OracleCardsOrderingComposer(
            $db: $db,
            $table: $db.oracleCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $SetsOrderingComposer get setCode {
    final $SetsOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.setCode,
      referencedTable: $db.sets,
      getReferencedColumn: (t) => t.code,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SetsOrderingComposer(
            $db: $db,
            $table: $db.sets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $PrintingsAnnotationComposer extends Composer<_$CardDatabase, Printings> {
  $PrintingsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scryfallId => $composableBuilder(
    column: $table.scryfallId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get collectorNumber => $composableBuilder(
    column: $table.collectorNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  GeneratedColumn<String> get rarity =>
      $composableBuilder(column: $table.rarity, builder: (column) => column);

  GeneratedColumn<String> get artist =>
      $composableBuilder(column: $table.artist, builder: (column) => column);

  GeneratedColumn<int> get finishes =>
      $composableBuilder(column: $table.finishes, builder: (column) => column);

  GeneratedColumn<String> get releasedAt => $composableBuilder(
    column: $table.releasedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imageStatus => $composableBuilder(
    column: $table.imageStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imageUri =>
      $composableBuilder(column: $table.imageUri, builder: (column) => column);

  GeneratedColumn<String> get printedName => $composableBuilder(
    column: $table.printedName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get printedTypeLine => $composableBuilder(
    column: $table.printedTypeLine,
    builder: (column) => column,
  );

  GeneratedColumn<String> get printedText => $composableBuilder(
    column: $table.printedText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get flavorText => $composableBuilder(
    column: $table.flavorText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get faces =>
      $composableBuilder(column: $table.faces, builder: (column) => column);

  GeneratedColumn<String> get borderColor => $composableBuilder(
    column: $table.borderColor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get frame =>
      $composableBuilder(column: $table.frame, builder: (column) => column);

  GeneratedColumn<String> get frameEffects => $composableBuilder(
    column: $table.frameEffects,
    builder: (column) => column,
  );

  GeneratedColumn<String> get promoTypes => $composableBuilder(
    column: $table.promoTypes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get fullArt =>
      $composableBuilder(column: $table.fullArt, builder: (column) => column);

  GeneratedColumn<bool> get promo =>
      $composableBuilder(column: $table.promo, builder: (column) => column);

  GeneratedColumn<int> get cardmarketId => $composableBuilder(
    column: $table.cardmarketId,
    builder: (column) => column,
  );

  $OracleCardsAnnotationComposer get oracleId {
    final $OracleCardsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.oracleId,
      referencedTable: $db.oracleCards,
      getReferencedColumn: (t) => t.oracleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $OracleCardsAnnotationComposer(
            $db: $db,
            $table: $db.oracleCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $SetsAnnotationComposer get setCode {
    final $SetsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.setCode,
      referencedTable: $db.sets,
      getReferencedColumn: (t) => t.code,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $SetsAnnotationComposer(
            $db: $db,
            $table: $db.sets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $PrintingsTableManager
    extends
        RootTableManager<
          _$CardDatabase,
          Printings,
          Printing,
          $PrintingsFilterComposer,
          $PrintingsOrderingComposer,
          $PrintingsAnnotationComposer,
          $PrintingsCreateCompanionBuilder,
          $PrintingsUpdateCompanionBuilder,
          (Printing, $PrintingsReferences),
          Printing,
          PrefetchHooks Function({bool oracleId, bool setCode})
        > {
  $PrintingsTableManager(_$CardDatabase db, Printings table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PrintingsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PrintingsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PrintingsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> scryfallId = const Value.absent(),
                Value<String> oracleId = const Value.absent(),
                Value<String> setCode = const Value.absent(),
                Value<String> collectorNumber = const Value.absent(),
                Value<String> lang = const Value.absent(),
                Value<String> rarity = const Value.absent(),
                Value<String?> artist = const Value.absent(),
                Value<int> finishes = const Value.absent(),
                Value<String> releasedAt = const Value.absent(),
                Value<String> imageStatus = const Value.absent(),
                Value<String?> imageUri = const Value.absent(),
                Value<String?> printedName = const Value.absent(),
                Value<String?> printedTypeLine = const Value.absent(),
                Value<String?> printedText = const Value.absent(),
                Value<String?> flavorText = const Value.absent(),
                Value<String?> faces = const Value.absent(),
                Value<String> borderColor = const Value.absent(),
                Value<String> frame = const Value.absent(),
                Value<String?> frameEffects = const Value.absent(),
                Value<String?> promoTypes = const Value.absent(),
                Value<bool> fullArt = const Value.absent(),
                Value<bool> promo = const Value.absent(),
                Value<int?> cardmarketId = const Value.absent(),
              }) => PrintingsCompanion(
                id: id,
                scryfallId: scryfallId,
                oracleId: oracleId,
                setCode: setCode,
                collectorNumber: collectorNumber,
                lang: lang,
                rarity: rarity,
                artist: artist,
                finishes: finishes,
                releasedAt: releasedAt,
                imageStatus: imageStatus,
                imageUri: imageUri,
                printedName: printedName,
                printedTypeLine: printedTypeLine,
                printedText: printedText,
                flavorText: flavorText,
                faces: faces,
                borderColor: borderColor,
                frame: frame,
                frameEffects: frameEffects,
                promoTypes: promoTypes,
                fullArt: fullArt,
                promo: promo,
                cardmarketId: cardmarketId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String scryfallId,
                required String oracleId,
                required String setCode,
                required String collectorNumber,
                required String lang,
                required String rarity,
                Value<String?> artist = const Value.absent(),
                required int finishes,
                required String releasedAt,
                required String imageStatus,
                Value<String?> imageUri = const Value.absent(),
                Value<String?> printedName = const Value.absent(),
                Value<String?> printedTypeLine = const Value.absent(),
                Value<String?> printedText = const Value.absent(),
                Value<String?> flavorText = const Value.absent(),
                Value<String?> faces = const Value.absent(),
                required String borderColor,
                required String frame,
                Value<String?> frameEffects = const Value.absent(),
                Value<String?> promoTypes = const Value.absent(),
                required bool fullArt,
                required bool promo,
                Value<int?> cardmarketId = const Value.absent(),
              }) => PrintingsCompanion.insert(
                id: id,
                scryfallId: scryfallId,
                oracleId: oracleId,
                setCode: setCode,
                collectorNumber: collectorNumber,
                lang: lang,
                rarity: rarity,
                artist: artist,
                finishes: finishes,
                releasedAt: releasedAt,
                imageStatus: imageStatus,
                imageUri: imageUri,
                printedName: printedName,
                printedTypeLine: printedTypeLine,
                printedText: printedText,
                flavorText: flavorText,
                faces: faces,
                borderColor: borderColor,
                frame: frame,
                frameEffects: frameEffects,
                promoTypes: promoTypes,
                fullArt: fullArt,
                promo: promo,
                cardmarketId: cardmarketId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Printings, Printing>(table),
                  $PrintingsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({oracleId = false, setCode = false}) {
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
                    if (oracleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.oracleId,
                        referencedTable: $PrintingsReferences._oracleIdTable(
                          db,
                        ),
                        referencedColumn: $PrintingsReferences
                            ._oracleIdTable(db)
                            .oracleId,
                      ) as T;
                    }
                    if (setCode) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.setCode,
                        referencedTable: $PrintingsReferences._setCodeTable(db),
                        referencedColumn: $PrintingsReferences
                            ._setCodeTable(db)
                            .code,
                      ) as T;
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

typedef $PrintingsProcessedTableManager =
    ProcessedTableManager<
      _$CardDatabase,
      Printings,
      Printing,
      $PrintingsFilterComposer,
      $PrintingsOrderingComposer,
      $PrintingsAnnotationComposer,
      $PrintingsCreateCompanionBuilder,
      $PrintingsUpdateCompanionBuilder,
      (Printing, $PrintingsReferences),
      Printing,
      PrefetchHooks Function({bool oracleId, bool setCode})
    >;
typedef $PricesCreateCompanionBuilder = PricesCompanion Function({
  required String scryfallId,
  Value<int?> eur,
  Value<int?> eurFoil,
  Value<int?> eurEtched,
  Value<int?> usd,
  Value<int?> usdFoil,
  Value<int?> usdEtched,
});
typedef $PricesUpdateCompanionBuilder = PricesCompanion Function({
  Value<String> scryfallId,
  Value<int?> eur,
  Value<int?> eurFoil,
  Value<int?> eurEtched,
  Value<int?> usd,
  Value<int?> usdFoil,
  Value<int?> usdEtched,
});

class $PricesFilterComposer extends Composer<_$CardDatabase, Prices> {
  $PricesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get scryfallId => $composableBuilder(
    column: $table.scryfallId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eur => $composableBuilder(
    column: $table.eur,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eurFoil => $composableBuilder(
    column: $table.eurFoil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eurEtched => $composableBuilder(
    column: $table.eurEtched,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get usd => $composableBuilder(
    column: $table.usd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get usdFoil => $composableBuilder(
    column: $table.usdFoil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get usdEtched => $composableBuilder(
    column: $table.usdEtched,
    builder: (column) => ColumnFilters(column),
  );
}

class $PricesOrderingComposer extends Composer<_$CardDatabase, Prices> {
  $PricesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get scryfallId => $composableBuilder(
    column: $table.scryfallId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eur => $composableBuilder(
    column: $table.eur,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eurFoil => $composableBuilder(
    column: $table.eurFoil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eurEtched => $composableBuilder(
    column: $table.eurEtched,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get usd => $composableBuilder(
    column: $table.usd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get usdFoil => $composableBuilder(
    column: $table.usdFoil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get usdEtched => $composableBuilder(
    column: $table.usdEtched,
    builder: (column) => ColumnOrderings(column),
  );
}

class $PricesAnnotationComposer extends Composer<_$CardDatabase, Prices> {
  $PricesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get scryfallId => $composableBuilder(
    column: $table.scryfallId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get eur =>
      $composableBuilder(column: $table.eur, builder: (column) => column);

  GeneratedColumn<int> get eurFoil =>
      $composableBuilder(column: $table.eurFoil, builder: (column) => column);

  GeneratedColumn<int> get eurEtched =>
      $composableBuilder(column: $table.eurEtched, builder: (column) => column);

  GeneratedColumn<int> get usd =>
      $composableBuilder(column: $table.usd, builder: (column) => column);

  GeneratedColumn<int> get usdFoil =>
      $composableBuilder(column: $table.usdFoil, builder: (column) => column);

  GeneratedColumn<int> get usdEtched =>
      $composableBuilder(column: $table.usdEtched, builder: (column) => column);
}

class $PricesTableManager
    extends
        RootTableManager<
          _$CardDatabase,
          Prices,
          PriceEntry,
          $PricesFilterComposer,
          $PricesOrderingComposer,
          $PricesAnnotationComposer,
          $PricesCreateCompanionBuilder,
          $PricesUpdateCompanionBuilder,
          (PriceEntry, BaseReferences<_$CardDatabase, Prices, PriceEntry>),
          PriceEntry,
          PrefetchHooks Function()
        > {
  $PricesTableManager(_$CardDatabase db, Prices table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PricesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PricesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PricesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> scryfallId = const Value.absent(),
                Value<int?> eur = const Value.absent(),
                Value<int?> eurFoil = const Value.absent(),
                Value<int?> eurEtched = const Value.absent(),
                Value<int?> usd = const Value.absent(),
                Value<int?> usdFoil = const Value.absent(),
                Value<int?> usdEtched = const Value.absent(),
              }) => PricesCompanion(
                scryfallId: scryfallId,
                eur: eur,
                eurFoil: eurFoil,
                eurEtched: eurEtched,
                usd: usd,
                usdFoil: usdFoil,
                usdEtched: usdEtched,
              ),
          createCompanionCallback:
              ({
                required String scryfallId,
                Value<int?> eur = const Value.absent(),
                Value<int?> eurFoil = const Value.absent(),
                Value<int?> eurEtched = const Value.absent(),
                Value<int?> usd = const Value.absent(),
                Value<int?> usdFoil = const Value.absent(),
                Value<int?> usdEtched = const Value.absent(),
              }) => PricesCompanion.insert(
                scryfallId: scryfallId,
                eur: eur,
                eurFoil: eurFoil,
                eurEtched: eurEtched,
                usd: usd,
                usdFoil: usdFoil,
                usdEtched: usdEtched,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Prices, PriceEntry>(table),
                  BaseReferences<_$CardDatabase, Prices, PriceEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $PricesProcessedTableManager =
    ProcessedTableManager<
      _$CardDatabase,
      Prices,
      PriceEntry,
      $PricesFilterComposer,
      $PricesOrderingComposer,
      $PricesAnnotationComposer,
      $PricesCreateCompanionBuilder,
      $PricesUpdateCompanionBuilder,
      (PriceEntry, BaseReferences<_$CardDatabase, Prices, PriceEntry>),
      PriceEntry,
      PrefetchHooks Function()
    >;
typedef $CardmarketPricesCreateCompanionBuilder =
    CardmarketPricesCompanion Function({
      required int cardmarketId,
      Value<int?> trend,
      Value<int?> trendFoil,
      Value<int?> low,
      Value<int?> lowFoil,
    });
typedef $CardmarketPricesUpdateCompanionBuilder =
    CardmarketPricesCompanion Function({
      Value<int> cardmarketId,
      Value<int?> trend,
      Value<int?> trendFoil,
      Value<int?> low,
      Value<int?> lowFoil,
    });

class $CardmarketPricesFilterComposer
    extends Composer<_$CardDatabase, CardmarketPrices> {
  $CardmarketPricesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get cardmarketId => $composableBuilder(
    column: $table.cardmarketId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get trend => $composableBuilder(
    column: $table.trend,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get trendFoil => $composableBuilder(
    column: $table.trendFoil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get low => $composableBuilder(
    column: $table.low,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lowFoil => $composableBuilder(
    column: $table.lowFoil,
    builder: (column) => ColumnFilters(column),
  );
}

class $CardmarketPricesOrderingComposer
    extends Composer<_$CardDatabase, CardmarketPrices> {
  $CardmarketPricesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get cardmarketId => $composableBuilder(
    column: $table.cardmarketId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get trend => $composableBuilder(
    column: $table.trend,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get trendFoil => $composableBuilder(
    column: $table.trendFoil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get low => $composableBuilder(
    column: $table.low,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lowFoil => $composableBuilder(
    column: $table.lowFoil,
    builder: (column) => ColumnOrderings(column),
  );
}

class $CardmarketPricesAnnotationComposer
    extends Composer<_$CardDatabase, CardmarketPrices> {
  $CardmarketPricesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get cardmarketId => $composableBuilder(
    column: $table.cardmarketId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get trend =>
      $composableBuilder(column: $table.trend, builder: (column) => column);

  GeneratedColumn<int> get trendFoil =>
      $composableBuilder(column: $table.trendFoil, builder: (column) => column);

  GeneratedColumn<int> get low =>
      $composableBuilder(column: $table.low, builder: (column) => column);

  GeneratedColumn<int> get lowFoil =>
      $composableBuilder(column: $table.lowFoil, builder: (column) => column);
}

class $CardmarketPricesTableManager
    extends
        RootTableManager<
          _$CardDatabase,
          CardmarketPrices,
          CardmarketPrice,
          $CardmarketPricesFilterComposer,
          $CardmarketPricesOrderingComposer,
          $CardmarketPricesAnnotationComposer,
          $CardmarketPricesCreateCompanionBuilder,
          $CardmarketPricesUpdateCompanionBuilder,
          (
            CardmarketPrice,
            BaseReferences<_$CardDatabase, CardmarketPrices, CardmarketPrice>,
          ),
          CardmarketPrice,
          PrefetchHooks Function()
        > {
  $CardmarketPricesTableManager(_$CardDatabase db, CardmarketPrices table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $CardmarketPricesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $CardmarketPricesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $CardmarketPricesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> cardmarketId = const Value.absent(),
                Value<int?> trend = const Value.absent(),
                Value<int?> trendFoil = const Value.absent(),
                Value<int?> low = const Value.absent(),
                Value<int?> lowFoil = const Value.absent(),
              }) => CardmarketPricesCompanion(
                cardmarketId: cardmarketId,
                trend: trend,
                trendFoil: trendFoil,
                low: low,
                lowFoil: lowFoil,
              ),
          createCompanionCallback:
              ({
                required int cardmarketId,
                Value<int?> trend = const Value.absent(),
                Value<int?> trendFoil = const Value.absent(),
                Value<int?> low = const Value.absent(),
                Value<int?> lowFoil = const Value.absent(),
              }) => CardmarketPricesCompanion.insert(
                cardmarketId: cardmarketId,
                trend: trend,
                trendFoil: trendFoil,
                low: low,
                lowFoil: lowFoil,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<CardmarketPrices, CardmarketPrice>(table),
                  BaseReferences<
                    _$CardDatabase,
                    CardmarketPrices,
                    CardmarketPrice
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $CardmarketPricesProcessedTableManager =
    ProcessedTableManager<
      _$CardDatabase,
      CardmarketPrices,
      CardmarketPrice,
      $CardmarketPricesFilterComposer,
      $CardmarketPricesOrderingComposer,
      $CardmarketPricesAnnotationComposer,
      $CardmarketPricesCreateCompanionBuilder,
      $CardmarketPricesUpdateCompanionBuilder,
      (
        CardmarketPrice,
        BaseReferences<_$CardDatabase, CardmarketPrices, CardmarketPrice>,
      ),
      CardmarketPrice,
      PrefetchHooks Function()
    >;
typedef $RulingsCreateCompanionBuilder = RulingsCompanion Function({
  Value<int> id,
  required String oracleId,
  required String source,
  required String publishedAt,
  required String comment,
});
typedef $RulingsUpdateCompanionBuilder = RulingsCompanion Function({
  Value<int> id,
  Value<String> oracleId,
  Value<String> source,
  Value<String> publishedAt,
  Value<String> comment,
});

class $RulingsFilterComposer extends Composer<_$CardDatabase, Rulings> {
  $RulingsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oracleId => $composableBuilder(
    column: $table.oracleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get comment => $composableBuilder(
    column: $table.comment,
    builder: (column) => ColumnFilters(column),
  );
}

class $RulingsOrderingComposer extends Composer<_$CardDatabase, Rulings> {
  $RulingsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oracleId => $composableBuilder(
    column: $table.oracleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get comment => $composableBuilder(
    column: $table.comment,
    builder: (column) => ColumnOrderings(column),
  );
}

class $RulingsAnnotationComposer extends Composer<_$CardDatabase, Rulings> {
  $RulingsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get oracleId =>
      $composableBuilder(column: $table.oracleId, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get comment =>
      $composableBuilder(column: $table.comment, builder: (column) => column);
}

class $RulingsTableManager
    extends
        RootTableManager<
          _$CardDatabase,
          Rulings,
          Ruling,
          $RulingsFilterComposer,
          $RulingsOrderingComposer,
          $RulingsAnnotationComposer,
          $RulingsCreateCompanionBuilder,
          $RulingsUpdateCompanionBuilder,
          (Ruling, BaseReferences<_$CardDatabase, Rulings, Ruling>),
          Ruling,
          PrefetchHooks Function()
        > {
  $RulingsTableManager(_$CardDatabase db, Rulings table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $RulingsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $RulingsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $RulingsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> oracleId = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> publishedAt = const Value.absent(),
                Value<String> comment = const Value.absent(),
              }) => RulingsCompanion(
                id: id,
                oracleId: oracleId,
                source: source,
                publishedAt: publishedAt,
                comment: comment,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String oracleId,
                required String source,
                required String publishedAt,
                required String comment,
              }) => RulingsCompanion.insert(
                id: id,
                oracleId: oracleId,
                source: source,
                publishedAt: publishedAt,
                comment: comment,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Rulings, Ruling>(table),
                  BaseReferences<_$CardDatabase, Rulings, Ruling>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $RulingsProcessedTableManager =
    ProcessedTableManager<
      _$CardDatabase,
      Rulings,
      Ruling,
      $RulingsFilterComposer,
      $RulingsOrderingComposer,
      $RulingsAnnotationComposer,
      $RulingsCreateCompanionBuilder,
      $RulingsUpdateCompanionBuilder,
      (Ruling, BaseReferences<_$CardDatabase, Rulings, Ruling>),
      Ruling,
      PrefetchHooks Function()
    >;
typedef $OracleSearchCreateCompanionBuilder = OracleSearchCompanion Function({
  required String name,
  required String typeLine,
  required String oracleText,
  Value<int> rowid,
});
typedef $OracleSearchUpdateCompanionBuilder = OracleSearchCompanion Function({
  Value<String> name,
  Value<String> typeLine,
  Value<String> oracleText,
  Value<int> rowid,
});

class $OracleSearchFilterComposer
    extends Composer<_$CardDatabase, OracleSearch> {
  $OracleSearchFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeLine => $composableBuilder(
    column: $table.typeLine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oracleText => $composableBuilder(
    column: $table.oracleText,
    builder: (column) => ColumnFilters(column),
  );
}

class $OracleSearchOrderingComposer
    extends Composer<_$CardDatabase, OracleSearch> {
  $OracleSearchOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeLine => $composableBuilder(
    column: $table.typeLine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oracleText => $composableBuilder(
    column: $table.oracleText,
    builder: (column) => ColumnOrderings(column),
  );
}

class $OracleSearchAnnotationComposer
    extends Composer<_$CardDatabase, OracleSearch> {
  $OracleSearchAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get typeLine =>
      $composableBuilder(column: $table.typeLine, builder: (column) => column);

  GeneratedColumn<String> get oracleText => $composableBuilder(
    column: $table.oracleText,
    builder: (column) => column,
  );
}

class $OracleSearchTableManager
    extends
        RootTableManager<
          _$CardDatabase,
          OracleSearch,
          OracleSearchData,
          $OracleSearchFilterComposer,
          $OracleSearchOrderingComposer,
          $OracleSearchAnnotationComposer,
          $OracleSearchCreateCompanionBuilder,
          $OracleSearchUpdateCompanionBuilder,
          (
            OracleSearchData,
            BaseReferences<_$CardDatabase, OracleSearch, OracleSearchData>,
          ),
          OracleSearchData,
          PrefetchHooks Function()
        > {
  $OracleSearchTableManager(_$CardDatabase db, OracleSearch table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $OracleSearchFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $OracleSearchOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $OracleSearchAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> name = const Value.absent(),
                Value<String> typeLine = const Value.absent(),
                Value<String> oracleText = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OracleSearchCompanion(
                name: name,
                typeLine: typeLine,
                oracleText: oracleText,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String name,
                required String typeLine,
                required String oracleText,
                Value<int> rowid = const Value.absent(),
              }) => OracleSearchCompanion.insert(
                name: name,
                typeLine: typeLine,
                oracleText: oracleText,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<OracleSearch, OracleSearchData>(table),
                  BaseReferences<
                    _$CardDatabase,
                    OracleSearch,
                    OracleSearchData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $OracleSearchProcessedTableManager =
    ProcessedTableManager<
      _$CardDatabase,
      OracleSearch,
      OracleSearchData,
      $OracleSearchFilterComposer,
      $OracleSearchOrderingComposer,
      $OracleSearchAnnotationComposer,
      $OracleSearchCreateCompanionBuilder,
      $OracleSearchUpdateCompanionBuilder,
      (
        OracleSearchData,
        BaseReferences<_$CardDatabase, OracleSearch, OracleSearchData>,
      ),
      OracleSearchData,
      PrefetchHooks Function()
    >;
typedef $PrintedSearchCreateCompanionBuilder = PrintedSearchCompanion Function({
  required String printedName,
  required String printedTypeLine,
  required String printedText,
  Value<int> rowid,
});
typedef $PrintedSearchUpdateCompanionBuilder = PrintedSearchCompanion Function({
  Value<String> printedName,
  Value<String> printedTypeLine,
  Value<String> printedText,
  Value<int> rowid,
});

class $PrintedSearchFilterComposer
    extends Composer<_$CardDatabase, PrintedSearch> {
  $PrintedSearchFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get printedName => $composableBuilder(
    column: $table.printedName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get printedTypeLine => $composableBuilder(
    column: $table.printedTypeLine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get printedText => $composableBuilder(
    column: $table.printedText,
    builder: (column) => ColumnFilters(column),
  );
}

class $PrintedSearchOrderingComposer
    extends Composer<_$CardDatabase, PrintedSearch> {
  $PrintedSearchOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get printedName => $composableBuilder(
    column: $table.printedName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get printedTypeLine => $composableBuilder(
    column: $table.printedTypeLine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get printedText => $composableBuilder(
    column: $table.printedText,
    builder: (column) => ColumnOrderings(column),
  );
}

class $PrintedSearchAnnotationComposer
    extends Composer<_$CardDatabase, PrintedSearch> {
  $PrintedSearchAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get printedName => $composableBuilder(
    column: $table.printedName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get printedTypeLine => $composableBuilder(
    column: $table.printedTypeLine,
    builder: (column) => column,
  );

  GeneratedColumn<String> get printedText => $composableBuilder(
    column: $table.printedText,
    builder: (column) => column,
  );
}

class $PrintedSearchTableManager
    extends
        RootTableManager<
          _$CardDatabase,
          PrintedSearch,
          PrintedSearchData,
          $PrintedSearchFilterComposer,
          $PrintedSearchOrderingComposer,
          $PrintedSearchAnnotationComposer,
          $PrintedSearchCreateCompanionBuilder,
          $PrintedSearchUpdateCompanionBuilder,
          (
            PrintedSearchData,
            BaseReferences<_$CardDatabase, PrintedSearch, PrintedSearchData>,
          ),
          PrintedSearchData,
          PrefetchHooks Function()
        > {
  $PrintedSearchTableManager(_$CardDatabase db, PrintedSearch table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PrintedSearchFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PrintedSearchOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PrintedSearchAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> printedName = const Value.absent(),
                Value<String> printedTypeLine = const Value.absent(),
                Value<String> printedText = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrintedSearchCompanion(
                printedName: printedName,
                printedTypeLine: printedTypeLine,
                printedText: printedText,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String printedName,
                required String printedTypeLine,
                required String printedText,
                Value<int> rowid = const Value.absent(),
              }) => PrintedSearchCompanion.insert(
                printedName: printedName,
                printedTypeLine: printedTypeLine,
                printedText: printedText,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<PrintedSearch, PrintedSearchData>(table),
                  BaseReferences<
                    _$CardDatabase,
                    PrintedSearch,
                    PrintedSearchData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $PrintedSearchProcessedTableManager =
    ProcessedTableManager<
      _$CardDatabase,
      PrintedSearch,
      PrintedSearchData,
      $PrintedSearchFilterComposer,
      $PrintedSearchOrderingComposer,
      $PrintedSearchAnnotationComposer,
      $PrintedSearchCreateCompanionBuilder,
      $PrintedSearchUpdateCompanionBuilder,
      (
        PrintedSearchData,
        BaseReferences<_$CardDatabase, PrintedSearch, PrintedSearchData>,
      ),
      PrintedSearchData,
      PrefetchHooks Function()
    >;

class $CardDatabaseManager {
  final _$CardDatabase _db;
  $CardDatabaseManager(this._db);
  $DbMetaTableManager get dbMeta => $DbMetaTableManager(_db, _db.dbMeta);
  $SetsTableManager get sets => $SetsTableManager(_db, _db.sets);
  $OracleCardsTableManager get oracleCards =>
      $OracleCardsTableManager(_db, _db.oracleCards);
  $PrintingsTableManager get printings =>
      $PrintingsTableManager(_db, _db.printings);
  $PricesTableManager get prices => $PricesTableManager(_db, _db.prices);
  $CardmarketPricesTableManager get cardmarketPrices =>
      $CardmarketPricesTableManager(_db, _db.cardmarketPrices);
  $RulingsTableManager get rulings => $RulingsTableManager(_db, _db.rulings);
  $OracleSearchTableManager get oracleSearch =>
      $OracleSearchTableManager(_db, _db.oracleSearch);
  $PrintedSearchTableManager get printedSearch =>
      $PrintedSearchTableManager(_db, _db.printedSearch);
}
