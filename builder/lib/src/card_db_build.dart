import 'dart:io';

import 'package:card_db_schema/card_db_schema.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';

import 'card_mapper.dart';
import 'cardmarket_price_guide.dart';
import 'json_access.dart';
import 'jsonl.dart';

/// Fichiers SQLite produits par une construction.
class BuildResult {
  BuildResult({
    required this.base,
    required this.prices,
    required this.packs,
    required this.stats,
  });

  final File base;
  final File prices;

  /// Packs de langue, indexés par code de langue.
  final Map<String, File> packs;

  final BuildStats stats;
}

/// Compteurs de la construction, pour le journal du pipeline.
class BuildStats {
  int digitalSkipped = 0;
  int withoutOracleIdSkipped = 0;
  int basePrintings = 0;
  final Map<String, int> packPrintings = {};
  int oracleCards = 0;
  int sets = 0;
  int rulings = 0;
  int prices = 0;
  int cardmarketPrices = 0;

  @override
  String toString() =>
      'cartes uniques : $oracleCards, extensions : $sets, '
      'impressions base : $basePrintings, packs : $packPrintings, '
      'prix : $prices, prix Cardmarket : $cardmarketPrices, '
      'rulings : $rulings, '
      'ignorées (numériques) : $digitalSkipped, '
      'ignorées (sans oracle_id) : $withoutOracleIdSkipped';
}

/// Construit la base anglaise, les packs de langue et le fichier de prix à
/// partir des fichiers bulk Scryfall `all_cards` et `rulings` (JSONL gzip).
///
/// Règles :
/// - les impressions numériques seules (`digital: true`) sont exclues ;
/// - la base contient les impressions anglaises, celles des langues sans
///   pack, et celles qui n'ont pas d'équivalent anglais (même extension,
///   même numéro) ;
/// - chaque pack contient les autres impressions de sa langue ;
/// - `oracle_cards`, `sets` et `rulings` sont entièrement dans la base ;
/// - si [cardmarketPriceGuide] est fourni (guide des prix Cardmarket, voir
///   [readCardmarketPriceGuide]), le fichier de prix contient aussi les prix
///   Cardmarket des produits présents dans la base ou les packs ;
/// - [usdPerEur] (dollars pour un euro) est noté dans le fichier de prix.
Future<BuildResult> buildCardDb({
  required File allCards,
  required File rulings,
  File? cardmarketPriceGuide,
  double? usdPerEur,
  required Directory outputDir,
  required DateTime scryfallUpdatedAt,
  void Function(String message)? log,
}) async {
  final stats = BuildStats();
  void info(String message) => log?.call(message);
  await outputDir.create(recursive: true);

  // La construction ouvre volontairement plusieurs CardDatabase en même
  // temps (base, prix, un pack par langue), chacune sur son propre fichier
  // et son propre exécuteur : l'avertissement de drift sur les instances
  // multiples (même exécuteur partagé) ne s'applique pas ici.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  // Passe 1 : clés des impressions anglaises, données Oracle, extensions.
  info('Passe 1 : lecture des cartes uniques et des extensions…');
  final englishKeys = <(String, String)>{};
  final oracleSources = <String, JsonObject>{};
  final sets = <String, CardSet>{};
  await for (final card in readJsonlGz(allCards)) {
    if (card.boolOr('digital', false)) continue;
    final oracleId = oracleIdOf(card);
    if (oracleId == null) continue;
    final lang = card.str('lang');
    if (lang == 'en') englishKeys.add(printingKeyOf(card));
    final known = oracleSources[oracleId];
    if (known == null || (known.str('lang') != 'en' && lang == 'en')) {
      oracleSources[oracleId] = card;
    }
    final setCode = card.str('set');
    final releasedAt = card.str('released_at');
    final set = sets[setCode];
    if (set == null ||
        (set.releasedAt != null && releasedAt.compareTo(set.releasedAt!) < 0)) {
      sets[setCode] = CardSet(
        code: setCode,
        name: card.str('set_name'),
        setType: card.str('set_type'),
        releasedAt: releasedAt,
      );
    }
  }

  final baseFile = File('${outputDir.path}/base.sqlite');
  final pricesFile = File('${outputDir.path}/prices.sqlite');
  final base = await _openFresh(baseFile, FileKinds.base, scryfallUpdatedAt);
  final prices = await _openFresh(
    pricesFile,
    FileKinds.prices,
    scryfallUpdatedAt,
  );
  final packFiles = <String, File>{};
  final packs = <String, CardDatabase>{};

  try {
    info('Écriture des cartes uniques et des extensions…');
    await base.batch((b) {
      b.insertAll(base.sets, sets.values);
      for (final entry in oracleSources.entries) {
        b.insert(base.oracleCards, mapOracleCard(entry.value, entry.key));
      }
    });
    stats
      ..sets = sets.length
      ..oracleCards = oracleSources.length;

    // Passe 2 : impressions et prix.
    info('Passe 2 : écriture des impressions et des prix…');
    final baseBuffer = <PrintingsCompanion>[];
    final packBuffers = <String, List<PrintingsCompanion>>{};
    final priceBuffer = <PriceEntry>[];
    final cardmarketIds = <int>{};
    const chunk = 5000;

    Future<void> flushBase() async {
      if (baseBuffer.isEmpty) return;
      await base.batch((b) => b.insertAll(base.printings, baseBuffer));
      baseBuffer.clear();
    }

    Future<void> flushPack(String lang) async {
      final buffer = packBuffers[lang]!;
      if (buffer.isEmpty) return;
      final pack = packs[lang] ??= await _openFresh(
        packFiles[lang] = File('${outputDir.path}/pack_$lang.sqlite'),
        FileKinds.pack,
        scryfallUpdatedAt,
        lang: lang,
      );
      await pack.batch((b) => b.insertAll(pack.printings, buffer));
      buffer.clear();
    }

    Future<void> flushPrices() async {
      if (priceBuffer.isEmpty) return;
      await prices.batch((b) => b.insertAll(prices.prices, priceBuffer));
      priceBuffer.clear();
    }

    await for (final card in readJsonlGz(allCards)) {
      if (card.boolOr('digital', false)) {
        stats.digitalSkipped++;
        continue;
      }
      final oracleId = oracleIdOf(card);
      if (oracleId == null) {
        stats.withoutOracleIdSkipped++;
        continue;
      }
      final lang = card.str('lang');
      final printing = mapPrinting(card, oracleId);
      if (printing.cardmarketId.value case final id?) cardmarketIds.add(id);
      final inBase =
          lang == 'en' ||
          !packLanguages.contains(lang) ||
          !englishKeys.contains(printingKeyOf(card));
      if (inBase) {
        baseBuffer.add(printing);
        stats.basePrintings++;
        if (baseBuffer.length >= chunk) await flushBase();
      } else {
        final buffer = packBuffers.putIfAbsent(lang, () => []);
        buffer.add(printing);
        stats.packPrintings.update(lang, (n) => n + 1, ifAbsent: () => 1);
        if (buffer.length >= chunk) await flushPack(lang);
      }
      final price = mapPrices(card);
      if (price != null) {
        priceBuffer.add(price);
        stats.prices++;
        if (priceBuffer.length >= chunk) await flushPrices();
      }
    }
    await flushBase();
    for (final lang in packBuffers.keys) {
      await flushPack(lang);
    }
    await flushPrices();

    if (usdPerEur != null) {
      await prices.writeMeta(MetaKeys.usdPerEur, '$usdPerEur');
    }
    if (cardmarketPriceGuide != null) {
      info('Prix Cardmarket…');
      final guide = await readCardmarketPriceGuide(
        cardmarketPriceGuide,
        wantedIds: cardmarketIds,
      );
      await prices.batch(
        (b) => b.insertAll(prices.cardmarketPrices, guide.prices.values),
      );
      if (guide.createdAt case final createdAt?) {
        await prices.writeMeta(
          MetaKeys.cardmarketUpdatedAt,
          createdAt.toUtc().toIso8601String(),
        );
      }
      stats.cardmarketPrices = guide.prices.length;
    }

    info('Écriture des rulings…');
    final rulingBuffer = <RulingsCompanion>[];
    await for (final ruling in readJsonlGz(rulings)) {
      if (!oracleSources.containsKey(ruling.str('oracle_id'))) continue;
      rulingBuffer.add(mapRuling(ruling));
      stats.rulings++;
    }
    await base.batch((b) => b.insertAll(base.rulings, rulingBuffer));

    info('Index de recherche et compactage…');
    await base.rebuildSearchIndexes();
    for (final db in [base, prices, ...packs.values]) {
      await db.customStatement('VACUUM');
    }
  } finally {
    for (final db in [base, prices, ...packs.values]) {
      await db.close();
    }
  }

  return BuildResult(
    base: baseFile,
    prices: pricesFile,
    packs: packFiles,
    stats: stats,
  );
}

Future<CardDatabase> _openFresh(
  File file,
  String kind,
  DateTime scryfallUpdatedAt, {
  String? lang,
}) async {
  if (await file.exists()) await file.delete();
  final db = CardDatabase(NativeDatabase(file));
  await db.writeMeta(
    MetaKeys.schemaVersion,
    '${CardDatabase.currentSchemaVersion}',
  );
  await db.writeMeta(MetaKeys.kind, kind);
  await db.writeMeta(
    MetaKeys.scryfallUpdatedAt,
    scryfallUpdatedAt.toUtc().toIso8601String(),
  );
  if (lang != null) await db.writeMeta(MetaKeys.lang, lang);
  return db;
}
