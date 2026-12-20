import 'dart:convert';
import 'dart:io';

import 'package:card_db_builder/card_db_builder.dart';
import 'package:card_db_schema/card_db_schema.dart';
import 'package:test/test.dart';

/// Cartes réelles extraites du fichier all_cards de Scryfall du 2026-12-19.
Map<String, JsonObject> _loadFixtures() {
  final cards = <String, JsonObject>{};
  for (final line in File('test/fixtures/cards.jsonl').readAsLinesSync()) {
    if (line.trim().isEmpty) continue;
    final card = JsonObject(jsonDecode(line) as Map<String, Object?>);
    cards['${card.str('name')}|${card.str('set')}|${card.str('lang')}'] = card;
  }
  return cards;
}

void main() {
  final fixtures = _loadFixtures();
  JsonObject card(String key) => fixtures[key]!;

  group('mapOracleCard', () {
    test('carte simple', () {
      final counterspell = card('Counterspell|mh2|en');
      final row = mapOracleCard(counterspell, oracleIdOf(counterspell)!);
      expect(row.name.value, 'Counterspell');
      expect(row.manaCost.value, '{U}{U}');
      expect(row.cmc.value, 2);
      expect(row.colors.value, ColorMask.blue);
      expect(row.colorIdentity.value, ColorMask.blue);
      expect(row.isExtra.value, isFalse);
      expect(row.faces.value, isNull);
      final legalities =
          jsonDecode(row.legalities.value) as Map<String, Object?>;
      expect(legalities['modern'], 'legal');
      // Les formats « not_legal » de la source ne sont pas conservés.
      final source = counterspell.objOrNull('legalities')!.raw;
      final notLegal = source.entries.where((e) => e.value == 'not_legal');
      expect(notLegal, isNotEmpty);
      for (final entry in notLegal) {
        expect(legalities.containsKey(entry.key), isFalse, reason: entry.key);
      }
      expect(legalities.length, source.length - notLegal.length);
    });

    test('carte transformable : texte et couleurs des faces', () {
      final farmhand = card('Ambitious Farmhand // Seasoned Cathar|mid|en');
      final row = mapOracleCard(farmhand, oracleIdOf(farmhand)!);
      expect(row.typeLine.value, contains(' // '));
      expect(row.oracleText.value, contains('\n//\n'));
      expect(row.colors.value, ColorMask.white);
      final faces = jsonDecode(row.faces.value!) as List<Object?>;
      expect(faces, hasLength(2));
      expect((faces[1] as Map<String, Object?>)['name'], 'Seasoned Cathar');
    });

    test('jeton marqué comme objet non jouable', () {
      final token = fixtures.values.firstWhere(
        (c) => c.str('layout') == 'token',
      );
      expect(mapOracleCard(token, oracleIdOf(token)!).isExtra.value, isTrue);
    });
  });

  group('mapPrinting', () {
    test('impression française : texte imprimé et image', () {
      final contresort = card('Counterspell|mh2|fr');
      final row = mapPrinting(contresort, oracleIdOf(contresort)!);
      expect(row.lang.value, 'fr');
      expect(row.printedName.value, 'Contresort');
      expect(row.collectorNumber.value, '267');
      expect(row.imageUri.value, startsWith('https://cards.scryfall.io/'));
    });

    test('impression transformable française : faces imprimées', () {
      final farmhand = card('Ambitious Farmhand // Seasoned Cathar|mid|fr');
      final row = mapPrinting(farmhand, oracleIdOf(farmhand)!);
      expect(row.printedName.value, 'Fermière ambitieuse // Cathare aguerrie');
      expect(row.imageUri.value, isNotNull);
      final faces = jsonDecode(row.faces.value!) as List<Object?>;
      expect(
        (faces[1] as Map<String, Object?>)['printed_name'],
        'Cathare aguerrie',
      );
      expect((faces[1] as Map<String, Object?>)['image_uri'], isNotNull);
    });

    test('finitions en masque', () {
      final counterspell = card('Counterspell|mh2|en');
      final row = mapPrinting(counterspell, oracleIdOf(counterspell)!);
      expect(
        row.finishes.value,
        FinishMask.fromNames(counterspell.strings('finishes')),
      );
    });
  });

  group('mapPrices', () {
    test('prix en centimes', () {
      final price = mapPrices(card('Counterspell|mh2|en'))!;
      expect(price.eur, 192);
    });

    test('aucun prix : pas de ligne', () {
      expect(mapPrices(card('Counterspell|mh2|fr')), isNull);
    });
  });
}
