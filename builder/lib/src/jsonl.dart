import 'dart:convert';
import 'dart:io';

import 'json_access.dart';

/// Lit un fichier JSONL compressé en gzip (format des fichiers bulk de
/// Scryfall) ligne par ligne, sans le charger entièrement en mémoire.
Stream<JsonObject> readJsonlGz(File file) async* {
  final lines = file
      .openRead()
      .transform(gzip.decoder)
      .transform(utf8.decoder)
      .transform(const LineSplitter());
  var lineNumber = 0;
  await for (final line in lines) {
    lineNumber++;
    if (line.trim().isEmpty) continue;
    final decoded = jsonDecode(line);
    if (decoded is! Map<String, Object?>) {
      throw FormatException(
        '${file.path}, ligne $lineNumber : objet JSON attendu',
      );
    }
    yield JsonObject(decoded);
  }
}
