import 'package:card_db_schema/card_db_schema.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:test/test.dart';

void main() {
  late CardDatabase db;

  setUp(() async {
    db = CardDatabase(NativeDatabase.memory());
    await db
        .into(db.sets)
        .insert(
          const CardSet(
            code: 'mid',
            name: 'Innistrad: Midnight Hunt',
            setType: 'expansion',
          ),
        );
    await db
        .into(db.oracleCards)
        .insert(
          OracleCardsCompanion.insert(
            oracleId: 'oracle-1',
            name: 'Seasoned Cathar',
            layout: 'normal',
            cmc: 2,
            typeLine: 'Creature — Human Soldier',
            oracleText: const Value('First strike'),
            colors: ColorMask.white,
            colorIdentity: ColorMask.white,
            keywords: '[]',
            legalities: '{"modern":"legal","standard":"not_legal"}',
            isExtra: false,
            reserved: false,
            gameChanger: false,
          ),
        );
    for (final (scryfallId, lang, printedName) in [
      ('print-en', 'en', null),
      ('print-fr', 'fr', 'Cathare aguerrie'),
    ]) {
      await db
          .into(db.printings)
          .insert(
            PrintingsCompanion.insert(
              scryfallId: scryfallId,
              oracleId: 'oracle-1',
              setCode: 'mid',
              collectorNumber: '2',
              lang: lang,
              rarity: 'uncommon',
              finishes: FinishMask.nonfoil | FinishMask.foil,
              releasedAt: '2021-09-24',
              imageStatus: 'highres_scan',
              printedName: Value(printedName),
              borderColor: 'black',
              frame: '2015',
              fullArt: false,
              promo: false,
            ),
          );
    }
  });

  tearDown(() => db.close());

  test('la base est créée avec la version de schéma courante', () async {
    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(
      version.read<int>('user_version'),
      CardDatabase.currentSchemaVersion,
    );
  });

  test('la recherche Oracle ignore les accents et la casse', () async {
    await db.rebuildSearchIndexes();
    final rows = await db
        .customSelect(
          'SELECT o.name FROM oracle_search s '
          'JOIN oracle_cards o ON o.id = s.rowid '
          "WHERE oracle_search MATCH 'seasoned'",
        )
        .get();
    expect(rows.map((r) => r.read<String>('name')), ['Seasoned Cathar']);
  });

  test('la recherche du texte imprimé ignore les accents', () async {
    await db.rebuildSearchIndexes();
    final rows = await db
        .customSelect(
          'SELECT p.scryfall_id FROM printed_search s '
          'JOIN printings p ON p.id = s.rowid '
          "WHERE printed_search MATCH 'cathare AND aguerrie'",
        )
        .get();
    expect(rows.map((r) => r.read<String>('scryfall_id')), ['print-fr']);
  });

  test("indexPrintingsAfter n'indexe que les impressions ajoutées", () async {
    final rows = await db
        .customSelect("SELECT id FROM printings WHERE scryfall_id = 'print-fr'")
        .getSingle();
    await db.indexPrintingsAfter(rows.read<int>('id') - 1);
    final count = await db
        .customSelect(
          "SELECT count(*) AS n FROM printed_search WHERE printed_search MATCH 'aguerrie'",
        )
        .getSingle();
    expect(count.read<int>('n'), 1);
  });

  test('les légalités se filtrent avec les fonctions JSON', () async {
    final rows = await db
        .customSelect(
          "SELECT name FROM oracle_cards WHERE json_extract(legalities, '\$.modern') = 'legal'",
        )
        .get();
    expect(rows, hasLength(1));
  });

  test('readMeta et writeMeta', () async {
    expect(await db.readMeta(MetaKeys.kind), isNull);
    await db.writeMeta(MetaKeys.kind, FileKinds.base);
    await db.writeMeta(MetaKeys.kind, FileKinds.pack);
    expect(await db.readMeta(MetaKeys.kind), FileKinds.pack);
  });
}
