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

/// Empreinte SHA-256 (hexadécimale) du contenu d'un fichier de base de
/// cartes.
///
/// Elle ne dépend que des données : ni de l'ordre d'insertion, ni des
/// identifiants locaux, ni de `db_meta` (qui contient des dates), ni de la
/// disposition physique du fichier. Deux constructions à partir des mêmes
/// données donnent donc la même empreinte.
String computeContentHash(File file) {
  final db = sqlite3.open(file.path, mode: OpenMode.readOnly);
  try {
    final output = _DigestSink();
    final input = sha256.startChunkedConversion(output);
    for (final MapEntry(key: table, value: orderBy) in _hashedTables.entries) {
      final columns = [
        for (final row in db.select('PRAGMA table_info($table)'))
          if (row['name'] != 'id') row['name'] as String,
      ];
      input.add(utf8.encode('#$table ${columns.join(',')}\n'));
      final statement = db.prepare(
        'SELECT ${columns.join(', ')} FROM $table ORDER BY $orderBy',
      );
      try {
        final cursor = statement.selectCursor();
        while (cursor.moveNext()) {
          final values = [
            for (final value in cursor.current.values) _jsonSafe(value),
          ];
          input.add(utf8.encode('${jsonEncode(values)}\n'));
        }
      } finally {
        statement.close();
      }
    }
    input.close();
    return output.value.toString();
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
