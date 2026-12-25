import 'package:drift/drift.dart';

part 'card_database.g.dart';

/// Base de cartes de MTG Collection.
///
/// Le même schéma sert à la base anglaise, aux packs de langue et au fichier
/// de prix : chaque fichier ne remplit que les tables qui le concernent.
/// La base de cartes n'est jamais migrée : elle est remplacée en entier.
@DriftDatabase(include: {'tables.drift'})
class CardDatabase extends _$CardDatabase {
  CardDatabase(super.executor);

  /// Version du format des fichiers publiés. À incrémenter à chaque
  /// modification de `tables.drift`.
  static const int currentSchemaVersion = 2;

  /// Tag de la release GitHub qui contient les fichiers de ce schéma et leur
  /// manifeste (`manifest.json`). Une app ne lit que la release de son
  /// schéma : un changement de schéma ne casse pas les versions installées.
  static const String releaseTag = 'card-db-v$currentSchemaVersion';

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) => throw UnsupportedError(
      'La base de cartes ne se migre pas (version $from vers $to) : '
      'elle doit être remplacée par un fichier du schéma $to.',
    ),
  );

  /// Reconstruit entièrement les deux index de recherche à partir des tables
  /// `oracle_cards` et `printings`.
  Future<void> rebuildSearchIndexes() async {
    await customStatement(
      "INSERT INTO oracle_search(oracle_search) VALUES ('rebuild')",
    );
    await customStatement(
      "INSERT INTO printed_search(printed_search) VALUES ('rebuild')",
    );
  }

  /// Plus grand identifiant de `printings` (0 si la table est vide).
  Future<int> lastPrintingId() async {
    final row = await customSelect(
      'SELECT coalesce(max(id), 0) AS last FROM printings',
    ).getSingle();
    return row.read<int>('last');
  }

  /// Ajoute à l'index de recherche du texte imprimé les impressions dont
  /// l'identifiant dépasse [afterId], c'est-à-dire celles qu'un pack vient
  /// d'ajouter (lire [lastPrintingId] avant l'ajout).
  ///
  /// Filtrer par langue ne suffit pas : la base contient déjà, et indexe, les
  /// impressions sans équivalent anglais, quelle que soit leur langue. Les
  /// indexer une seconde fois créerait des doublons dans l'index.
  Future<void> indexPrintingsAfter(int afterId) async {
    await customStatement(
      'INSERT INTO printed_search(rowid, printed_name, printed_type_line, '
      'printed_text) SELECT id, printed_name, printed_type_line, printed_text '
      'FROM printings WHERE id > ?',
      [afterId],
    );
  }

  /// Lit une valeur de `db_meta`, ou `null` si elle est absente.
  Future<String?> readMeta(String key) async {
    final row = await (select(
      dbMeta,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  /// Écrit (ou remplace) une valeur de `db_meta`.
  Future<void> writeMeta(String key, String value) async {
    await into(dbMeta)
        .insertOnConflictUpdate(DbMetaEntry(key: key, value: value));
  }
}

/// Clés utilisées dans la table `db_meta`.
abstract final class MetaKeys {
  /// Version du schéma (voir [CardDatabase.currentSchemaVersion]).
  static const schemaVersion = 'schema_version';

  /// Type du fichier : voir [FileKinds].
  static const kind = 'kind';

  /// Langue d'un pack (code Scryfall, par exemple `fr`).
  static const lang = 'lang';

  /// Date de mise à jour du fichier bulk Scryfall utilisé (ISO 8601).
  static const scryfallUpdatedAt = 'scryfall_updated_at';

  /// Marque, dans la base assemblée sur l'appareil, qu'un pack de langue a
  /// été ajouté. La présence d'impressions dans une langue ne le prouve pas :
  /// la base contient déjà celles qui n'ont pas d'équivalent anglais.
  static String installedPack(String lang) => 'installed_pack_$lang';

  /// Date du guide des prix Cardmarket utilisé (ISO 8601), dans le fichier
  /// de prix ; absente si les prix Cardmarket ne sont pas récupérés.
  static const cardmarketUpdatedAt = 'cardmarket_updated_at';

  /// Dollars pour un euro (taux de référence de la BCE), dans le fichier de
  /// prix ; absente si le taux n'a pas été récupéré.
  static const usdPerEur = 'usd_per_eur';
}

/// Valeurs possibles de [MetaKeys.kind].
abstract final class FileKinds {
  static const base = 'base';
  static const pack = 'pack';
  static const prices = 'prices';
}
