import 'dart:convert';
import 'dart:io';

import 'package:card_db_builder/card_db_builder.dart';
import 'package:card_db_schema/card_db_schema.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:test/test.dart';

final _scryfallDate = DateTime.utc(2026, 12, 19, 22, 23, 26);

/// Compresse un fichier de test JSONL en gzip, comme les fichiers bulk.
File _gzipFixture(String name, Directory dir) {
  final source = File('test/fixtures/$name');
  final target = File('${dir.path}/$name.gz')
    ..writeAsBytesSync(gzip.encode(source.readAsBytesSync()));
  return target;
}

Future<BuildResult> _build(Directory dir, String subdir) => buildCardDb(
  allCards: _gzipFixture('cards.jsonl', dir),
  rulings: _gzipFixture('rulings.jsonl', dir),
  outputDir: Directory('${dir.path}/$subdir'),
  scryfallUpdatedAt: _scryfallDate,
);

List<Map<String, Object?>> _query(File file, String sql) {
  final db = sqlite3.open(file.path, mode: OpenMode.readOnly);
  try {
    return [for (final row in db.select(sql)) Map.of(row)];
  } finally {
    db.close();
  }
}

void main() {
  late Directory dir;

  setUp(() => dir = Directory.systemTemp.createTempSync('card_db_test_'));
  tearDown(() => dir.deleteSync(recursive: true));

  group('buildCardDb', () {
    test('répartit les impressions entre la base et les packs', () async {
      final result = await _build(dir, 'build');

      final basePrintings = _query(
        result.base,
        'SELECT set_code, collector_number, lang FROM printings '
        'ORDER BY set_code, collector_number',
      );
      // Anglais + impression japonaise sans équivalent anglais.
      // L'impression numérique (yeoe) est exclue.
      expect(basePrintings.map((r) => r['lang']).toSet(), {'en', 'ja'});
      expect(basePrintings.map((r) => r['set_code']), isNot(contains('yeoe')));
      expect(
        basePrintings.where((r) => r['lang'] == 'ja').single['set_code'],
        'pwcs',
      );

      expect(result.packs.keys, ['fr']);
      final frNames = _query(
        result.packs['fr']!,
        'SELECT printed_name FROM printings ORDER BY printed_name',
      ).map((r) => r['printed_name']);
      expect(frNames, [
        'Contresort',
        'Fermière ambitieuse // Cathare aguerrie',
      ]);

      expect(result.stats.digitalSkipped, 1);
    });

    test('cartes uniques, rulings, prix et métadonnées', () async {
      final result = await _build(dir, 'build');

      final oracleNames = _query(
        result.base,
        'SELECT name FROM oracle_cards',
      ).map((r) => r['name']);
      expect(oracleNames, contains('Pteramander'));
      expect(oracleNames, isNot(contains('Mine Security')));

      final rulings = _query(
        result.base,
        'SELECT count(*) AS n FROM rulings',
      ).single['n'];
      expect(rulings, result.stats.rulings);
      expect(rulings, greaterThan(0));

      final eur = _query(
        result.prices,
        "SELECT p.eur FROM prices p WHERE p.scryfall_id = "
        "'${_idOf('Counterspell', 'en')}'",
      ).single['eur'];
      expect(eur, 192);

      final meta = {
        for (final row in _query(result.packs['fr']!, 'SELECT * FROM db_meta'))
          row['key']: row['value'],
      };
      expect(meta[MetaKeys.kind], FileKinds.pack);
      expect(meta[MetaKeys.lang], 'fr');
      expect(
        meta[MetaKeys.schemaVersion],
        '${CardDatabase.currentSchemaVersion}',
      );
    });

    test('la base est consultable par la recherche plein texte', () async {
      final result = await _build(dir, 'build');
      final hits = _query(
        result.base,
        "SELECT o.name FROM oracle_search s JOIN oracle_cards o "
        "ON o.id = s.rowid WHERE oracle_search MATCH 'counter'",
      ).map((r) => r['name']);
      expect(hits, contains('Counterspell'));
    });

    test(
      "l'empreinte du contenu est stable d'une construction à l'autre",
      () async {
        final first = await _build(dir, 'a');
        final second = await _build(dir, 'b');
        expect(computeContentHash(first.base), computeContentHash(second.base));
        expect(
          computeContentHash(first.packs['fr']!),
          computeContentHash(second.packs['fr']!),
        );
      },
    );
  });

  test('taux de change noté dans le fichier de prix', () async {
    const xml =
        "<Cube time='2026-12-24'><Cube currency='USD' rate='1.0695'/>"
        "<Cube currency='JPY' rate='160.1'/></Cube>";
    expect(readUsdPerEur(xml), 1.0695);
    expect(readUsdPerEur('<html>erreur</html>'), isNull);
    final result = await buildCardDb(
      allCards: _gzipFixture('cards.jsonl', dir),
      rulings: _gzipFixture('rulings.jsonl', dir),
      usdPerEur: 1.0695,
      outputDir: Directory('${dir.path}/build'),
      scryfallUpdatedAt: _scryfallDate,
    );
    expect(
      _query(
        result.prices,
        "SELECT value FROM db_meta WHERE key = '${MetaKeys.usdPerEur}'",
      ).single['value'],
      '1.0695',
    );
  });

  group('prix Cardmarket', () {
    test('sans guide, la table est vide et sans date', () async {
      final result = await _build(dir, 'build');
      expect(_query(result.prices, 'SELECT * FROM cardmarket_prices'), isEmpty);
      expect(
        _query(
          result.prices,
          "SELECT * FROM db_meta WHERE key = 'cardmarket_updated_at'",
        ),
        isEmpty,
      );
    });

    test('garde les produits de la base qui ont un prix', () async {
      final result = await buildCardDb(
        allCards: _gzipFixture('cards.jsonl', dir),
        rulings: _gzipFixture('rulings.jsonl', dir),
        cardmarketPriceGuide: File('test/fixtures/cardmarket_price_guide.json'),
        outputDir: Directory('${dir.path}/build'),
        scryfallUpdatedAt: _scryfallDate,
      );
      // 297665 n'a que des prix à 0 ; le produit 1 n'est pas dans la base.
      expect(
        _query(
          result.prices,
          'SELECT * FROM cardmarket_prices ORDER BY cardmarket_id',
        ),
        [
          {
            'cardmarket_id': 564638,
            'trend': 205,
            'trend_foil': 640,
            'low': 150,
            'low_foil': 499,
          },
          {
            'cardmarket_id': 574956,
            'trend': 25,
            'trend_foil': null,
            'low': 2,
            'low_foil': null,
          },
        ],
      );
      expect(
        _query(
          result.prices,
          "SELECT value FROM db_meta WHERE key = 'cardmarket_updated_at'",
        ).single['value'],
        '2026-12-20T01:41:17.000Z',
      );
      expect(result.stats.cardmarketPrices, 2);
    });

    test('refuse un fichier sans liste de prix', () async {
      final file = File('${dir.path}/guide.json')..writeAsStringSync('{}');
      expect(
        readCardmarketPriceGuide(file, wantedIds: {1}),
        throwsFormatException,
      );
    });

    test('conversion en centimes', () {
      expect(euroCents(0.07), 7);
      expect(euroCents(0.29), 29);
      expect(euroCents(4.99), 499);
      expect(euroCents(12), 1200);
      expect(euroCents(0), isNull);
      expect(euroCents(null), isNull);
      expect(euroCents('1.5'), isNull);
    });
  });

  group('preparePublication', () {
    test('première publication : tout est à téléverser', () async {
      final build = await _build(dir, 'build');
      final plan = await preparePublication(
        build: build,
        outputDir: Directory('${dir.path}/out'),
        baseUrl: 'https://example.org/release',
        now: DateTime.utc(2026, 12, 20),
        scryfallUpdatedAt: _scryfallDate,
      );
      expect(plan.uploads, hasLength(3));
      expect(
        plan.manifest.base.url,
        startsWith('https://example.org/release/base-'),
      );
      expect(plan.manifest.packs.keys, ['fr']);

      final written = Manifest.fromJson(
        jsonDecode(File('${dir.path}/out/manifest.json').readAsStringSync())
            as Map<String, Object?>,
      );
      expect(written.toJson(), plan.manifest.toJson());

      // Le fichier compressé correspond à l'empreinte annoncée.
      final baseGz = plan.uploads.firstWhere(
        (f) => f.uri.pathSegments.last.startsWith('base-'),
      );
      expect(await computeFileSha256(baseGz), plan.manifest.base.sha256);
      expect(
        File('${dir.path}/out/uploads.txt').readAsLinesSync(),
        hasLength(3),
      );
    });

    test('contenu inchangé : rien à téléverser, entrées réutilisées', () async {
      final first = await preparePublication(
        build: await _build(dir, 'a'),
        outputDir: Directory('${dir.path}/out1'),
        baseUrl: 'https://example.org/release',
        now: DateTime.utc(2026, 12, 20),
        scryfallUpdatedAt: _scryfallDate,
      );
      final second = await preparePublication(
        build: await _build(dir, 'b'),
        outputDir: Directory('${dir.path}/out2'),
        baseUrl: 'https://example.org/release',
        now: DateTime.utc(2026, 12, 21),
        scryfallUpdatedAt: _scryfallDate,
        previous: first.manifest,
      );
      expect(second.uploads, isEmpty);
      expect(second.manifest.base.toJson(), first.manifest.base.toJson());
      expect(second.manifest.base.publishedAt, DateTime.utc(2026, 12, 20));
      expect(second.manifest.generatedAt, DateTime.utc(2026, 12, 21));
    });

    group('changements secondaires', () {
      late Manifest first;

      setUp(() async {
        first = (await preparePublication(
          build: await _build(dir, 'a'),
          outputDir: Directory('${dir.path}/out1'),
          baseUrl: 'https://example.org/release',
          now: DateTime.utc(2026, 12, 20),
          scryfallUpdatedAt: _scryfallDate,
        )).manifest;
      });

      Future<PublishPlan> publishAfter(String sql, DateTime now) async {
        final build = await _build(dir, 'b');
        final db = sqlite3.open(build.base.path);
        db.execute(sql);
        expect(db.updatedRows, greaterThan(0));
        db.close();
        return preparePublication(
          build: build,
          outputDir: Directory('${dir.path}/out2'),
          baseUrl: 'https://example.org/release',
          now: now,
          scryfallUpdatedAt: _scryfallDate,
          previous: first,
        );
      }

      const secondary =
          'UPDATE printings SET cardmarket_id = 42, '
          "image_uri = replace(image_uri, '.jpg?', '.jpg?9'), "
          "faces = replace(faces, '.jpg?', '.jpg?9')";

      test('pas republiés tout de suite', () async {
        final plan = await publishAfter(secondary, DateTime.utc(2026, 12, 21));
        expect(plan.uploads, isEmpty);
        expect(plan.manifest.base.toJson(), first.base.toJson());
      });

      test('publiés au bout du délai', () async {
        final plan = await publishAfter(secondary, DateTime.utc(2026, 12, 27));
        expect(plan.uploads, hasLength(1));
        expect(plan.manifest.base.contentHash, isNot(first.base.contentHash));
      });

      test('un vrai changement est publié tout de suite', () async {
        final plan = await publishAfter(
          "UPDATE printings SET image_status = 'autre'",
          DateTime.utc(2026, 12, 21),
        );
        expect(plan.uploads, hasLength(1));
      });
    });
  });
}

String _idOf(String name, String lang) {
  for (final line in File('test/fixtures/cards.jsonl').readAsLinesSync()) {
    if (line.trim().isEmpty) continue;
    final card = jsonDecode(line) as Map<String, Object?>;
    if (card['name'] == name && card['lang'] == lang) {
      return card['id']! as String;
    }
  }
  throw StateError('Carte absente des données de test : $name ($lang)');
}
