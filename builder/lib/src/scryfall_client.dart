import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'json_access.dart';

/// Description d'un fichier bulk Scryfall (`GET /bulk-data`).
class BulkFile {
  BulkFile({
    required this.type,
    required this.downloadUri,
    required this.updatedAt,
  });

  final String type;
  final Uri downloadUri;
  final DateTime updatedAt;
}

/// Accès minimal à Scryfall pour le pipeline.
///
/// Respecte les règles de https://scryfall.com/docs/api : en-têtes
/// `User-Agent` (propre à l'application) et `Accept` sur toutes les requêtes.
/// Le pipeline ne fait qu'une requête à api.scryfall.com par exécution ; les
/// fichiers bulk viennent de data.scryfall.io, qui n'a pas de limite.
class ScryfallClient {
  ScryfallClient({required this.userAgent, http.Client? client})
    : _client = client ?? http.Client();

  static final Uri bulkDataUri = Uri.parse(
    'https://api.scryfall.com/bulk-data',
  );

  final String userAgent;
  final http.Client _client;

  Map<String, String> get _headers => {
    'User-Agent': userAgent,
    'Accept': 'application/json',
  };

  /// Liste des fichiers bulk, indexés par type (`all_cards`, `rulings`…).
  Future<Map<String, BulkFile>> listBulkFiles() async {
    final response = await _client.get(bulkDataUri, headers: _headers);
    if (response.statusCode != 200) {
      throw HttpException(
        'GET $bulkDataUri : statut ${response.statusCode}',
        uri: bulkDataUri,
      );
    }
    final body = JsonObject(
      jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, Object?>,
    );
    return {
      for (final item in body.objects('data'))
        item.str('type'): BulkFile(
          type: item.str('type'),
          downloadUri: Uri.parse(item.str('jsonl_download_uri')),
          updatedAt: DateTime.parse(item.str('updated_at')).toUtc(),
        ),
    };
  }

  /// Télécharge [uri] dans [destination] en flux continu.
  Future<void> download(Uri uri, File destination) async {
    final request = http.Request('GET', uri)..headers.addAll(_headers);
    final response = await _client.send(request);
    if (response.statusCode != 200) {
      throw HttpException('GET $uri : statut ${response.statusCode}', uri: uri);
    }
    await destination.parent.create(recursive: true);
    await response.stream.pipe(destination.openWrite());
  }

  void close() => _client.close();
}
