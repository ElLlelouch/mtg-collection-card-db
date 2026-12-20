import 'dart:convert';

import 'package:card_db_schema/card_db_schema.dart';
import 'package:test/test.dart';

ManifestFile _file(String name) => ManifestFile(
  url: 'https://example.org/$name.sqlite.gz',
  contentHash: 'hash-$name',
  sha256: 'sha-$name',
  size: 10,
  uncompressedSize: 40,
  publishedAt: DateTime.utc(2026, 12, 20),
);

void main() {
  test('aller-retour JSON', () {
    final manifest = Manifest(
      schemaVersion: 1,
      generatedAt: DateTime.utc(2026, 12, 20, 6),
      scryfallUpdatedAt: DateTime.utc(2026, 12, 19, 22, 23),
      base: _file('base'),
      prices: _file('prices'),
      packs: {'fr': _file('fr'), 'de': _file('de')},
    );
    final decoded = Manifest.fromJson(
      jsonDecode(jsonEncode(manifest.toJson())) as Map<String, Object?>,
    );
    expect(decoded.toJson(), manifest.toJson());
    expect(decoded.packs.keys, unorderedEquals(['fr', 'de']));
    expect(decoded.base.publishedAt, DateTime.utc(2026, 12, 20));
  });

  test('format inconnu refusé', () {
    expect(
      () => Manifest.fromJson({'formatVersion': 99}),
      throwsFormatException,
    );
  });

  test('champ manquant refusé', () {
    final json = Manifest(
      schemaVersion: 1,
      generatedAt: DateTime.utc(2026),
      scryfallUpdatedAt: DateTime.utc(2026),
      base: _file('base'),
      prices: _file('prices'),
      packs: const {},
    ).toJson()..remove('base');
    expect(() => Manifest.fromJson(json), throwsFormatException);
  });
}
