import 'package:card_db_builder/card_db_builder.dart';
import 'package:card_db_schema/card_db_schema.dart';
import 'package:test/test.dart';

ManifestFile _file(String name) => ManifestFile(
  url: 'https://github.com/o/r/releases/download/card-db-v1/$name',
  contentHash: name,
  sha256: name,
  size: 1,
  uncompressedSize: 1,
  publishedAt: DateTime.utc(2026),
);

Manifest _manifest(String base, String prices, Map<String, String> packs) =>
    Manifest(
      schemaVersion: 1,
      generatedAt: DateTime.utc(2026),
      scryfallUpdatedAt: DateTime.utc(2026),
      base: _file(base),
      prices: _file(prices),
      packs: {for (final e in packs.entries) e.key: _file(e.value)},
    );

void main() {
  test('garde le manifeste, la génération courante et la précédente', () {
    final previous = _manifest('base-a.sqlite.gz', 'prices-a.sqlite.gz', {
      'fr': 'pack_fr-a.sqlite.gz',
    });
    final current = _manifest('base-a.sqlite.gz', 'prices-b.sqlite.gz', {
      'fr': 'pack_fr-b.sqlite.gz',
    });
    final toDelete = assetsToDelete(
      assets: [
        'manifest.json',
        'base-a.sqlite.gz',
        'prices-0.sqlite.gz',
        'prices-a.sqlite.gz',
        'prices-b.sqlite.gz',
        'pack_fr-0.sqlite.gz',
        'pack_fr-a.sqlite.gz',
        'pack_fr-b.sqlite.gz',
      ],
      current: current,
      previous: previous,
    );
    expect(toDelete, ['pack_fr-0.sqlite.gz', 'prices-0.sqlite.gz']);
  });

  test('sans manifeste précédent', () {
    final current = _manifest('base-a.sqlite.gz', 'prices-a.sqlite.gz', {});
    expect(
      assetsToDelete(
        assets: ['manifest.json', 'base-a.sqlite.gz', 'base-0.sqlite.gz'],
        current: current,
      ),
      ['base-0.sqlite.gz'],
    );
  });
}
