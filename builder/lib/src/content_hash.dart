import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:sqlite3/sqlite3.dart';

/// Tables prises en compte dans l'empreinte, avec leur ordre de lecture
/// (clé naturelle, indépendante des identifiants locaux `id`).
const Map<String, String> _hashedTables = {
  'sets': 'code',
  'oracle_cards': 'oracle_id',
  'printings': 'scryfall_id',
  'prices': 'scryfall_id',
  'cardmarket_prices': 'cardmarket_id',
  'rulings': 'oracle_id, published_at, source, comment',
};

/// Horodatage d'une adresse d'image Scryfall (`….jpg?1782892054`).
final _imageVersion = RegExp(r'(\.(?:jpg|png|webp))\?\d+');

/// Empreintes du contenu d'un fichier : `full` compte toutes les données,
/// `significant` ignore celles qui changent presque chaque jour sans effet
/// notable dans l'app :
/// - `printings.cardmarket_id` ;
/// - l'horodatage des adresses d'images : Scryfall a remplacé l'image, mais
///   l'ancienne adresse répond toujours (vérifié le 2026-12-22).
typedef ContentHashes = ({String full, String significant});

/// Empreinte SHA-256 (hexadécimale) du contenu d'un fichier de base de
/// cartes.
///
/// Elle ne dépend que des données : ni de l'ordre d'insertion, ni des
/// identifiants locaux, ni de `db_meta` (qui contient des dates), ni de la
/// disposition physique du fichier. Deux constructions à partir des mêmes
/// données donnent donc la même empreinte.
String computeContentHash(File file) => computeContentHashes(file).full;

/// Les deux empreintes du contenu de [file], voir [ContentHashes].
ContentHashes computeContentHashes(File file) {
  final db = sqlite3.open(file.path, mode: OpenMode.readOnly);
  try {
    final output = _DigestSink();
    final input = sha256.startChunkedConversion(output);
    final significantOutput = _DigestSink();
    final significantInput = sha256.startChunkedConversion(significantOutput);
    for (final MapEntry(key: table, value: orderBy) in _hashedTables.entries) {
      final columns = [
        for (final row in db.select('PRAGMA table_info($table)'))
          if (row['name'] != 'id') row['name'] as String,
      ];
      final header = utf8.encode('#$table ${columns.join(',')}\n');
      input.add(header);
      significantInput.add(header);
      final printings = table == 'printings';
      final cardmarketId = columns.indexOf('cardmarket_id');
      final images = [columns.indexOf('image_uri'), columns.indexOf('faces')];
      final statement = db.prepare(
        'SELECT ${columns.join(', ')} FROM $table ORDER BY $orderBy',
      );
      try {
        final cursor = statement.selectCursor();
        while (cursor.moveNext()) {
          final values = [
            for (final value in cursor.current.values) _jsonSafe(value),
          ];
          final line = utf8.encode('${jsonEncode(values)}\n');
          input.add(line);
          if (!printings) {
            significantInput.add(line);
            continue;
          }
          values[cardmarketId] = null;
          for (final index in images) {
            if (values[index] case final String text) {
              values[index] = text.replaceAllMapped(
                _imageVersion,
                (match) => match[1]!,
              );
            }
          }
          significantInput.add(utf8.encode('${jsonEncode(values)}\n'));
        }
      } finally {
        statement.close();
      }
    }
    input.close();
    significantInput.close();
    return (
      full: output.value.toString(),
      significant: significantOutput.value.toString(),
    );
  } finally {
    db.close();
  }
}

/// Empreinte SHA-256 (hexadécimale) des octets d'un fichier.
Future<String> computeFileSha256(File file) async =>
    (await sha256.bind(file.openRead()).first).toString();

Object? _jsonSafe(Object? value) =>
    value is Uint8List ? base64Encode(value) : value;

class _DigestSink implements Sink<Digest> {
  Digest? _value;

  Digest get value => _value!;

  @override
  void add(Digest data) => _value = data;

  @override
  void close() {}
}
