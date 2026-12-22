/// Manifeste publié par le pipeline : il décrit les fichiers disponibles
/// (base anglaise, packs de langue, prix) pour une version du schéma.
///
/// L'app compare le [ManifestFile.contentHash] de chaque fichier avec celui
/// du fichier installé pour savoir quoi télécharger.
class Manifest {
  const Manifest({
    required this.schemaVersion,
    required this.generatedAt,
    required this.scryfallUpdatedAt,
    required this.base,
    required this.prices,
    required this.packs,
  });

  /// Version du format du manifeste lui-même.
  static const int currentFormatVersion = 1;

  /// Version du schéma des fichiers décrits (voir `CardDatabase`).
  final int schemaVersion;

  /// Date de génération du manifeste (UTC).
  final DateTime generatedAt;

  /// Date de mise à jour des données Scryfall utilisées (UTC).
  final DateTime scryfallUpdatedAt;

  final ManifestFile base;
  final ManifestFile prices;

  /// Packs de langue, indexés par code de langue Scryfall (`fr`, `de`…).
  final Map<String, ManifestFile> packs;

  factory Manifest.fromJson(Map<String, Object?> json) {
    final formatVersion = _readInt(json, 'formatVersion');
    if (formatVersion != currentFormatVersion) {
      throw FormatException(
        'Format de manifeste non pris en charge : $formatVersion',
      );
    }
    final packsJson = _read<Map<String, Object?>>(json, 'packs');
    return Manifest(
      schemaVersion: _readInt(json, 'schemaVersion'),
      generatedAt: _readDate(json, 'generatedAt'),
      scryfallUpdatedAt: _readDate(json, 'scryfallUpdatedAt'),
      base: ManifestFile.fromJson(_read<Map<String, Object?>>(json, 'base')),
      prices: ManifestFile.fromJson(
        _read<Map<String, Object?>>(json, 'prices'),
      ),
      packs: {
        for (final entry in packsJson.entries)
          entry.key: ManifestFile.fromJson(
            _cast<Map<String, Object?>>(entry.value, 'packs.${entry.key}'),
          ),
      },
    );
  }

  Map<String, Object?> toJson() => {
    'formatVersion': currentFormatVersion,
    'schemaVersion': schemaVersion,
    'generatedAt': generatedAt.toUtc().toIso8601String(),
    'scryfallUpdatedAt': scryfallUpdatedAt.toUtc().toIso8601String(),
    'base': base.toJson(),
    'prices': prices.toJson(),
    'packs': {
      for (final lang in packs.keys.toList()..sort())
        lang: packs[lang]!.toJson(),
    },
  };
}

/// Un fichier publié (compressé en gzip).
class ManifestFile {
  const ManifestFile({
    required this.url,
    required this.contentHash,
    required this.sha256,
    required this.size,
    required this.uncompressedSize,
    required this.publishedAt,
    this.significantHash,
  });

  /// Adresse de téléchargement du fichier compressé.
  final String url;

  /// Empreinte SHA-256 du contenu des tables (indépendante de la
  /// disposition physique du fichier SQLite). Sert à détecter un changement.
  final String contentHash;

  /// Empreinte SHA-256 du fichier compressé. Sert à vérifier le téléchargement.
  final String sha256;

  /// Taille du fichier compressé, en octets.
  final int size;

  /// Taille du fichier SQLite décompressé, en octets.
  final int uncompressedSize;

  /// Date de première publication de ce contenu (UTC).
  final DateTime publishedAt;

  /// Empreinte SHA-256 du contenu sans les données secondaires (voir
  /// `computeContentHashes` du générateur). Sert au générateur à ne pas
  /// republier un fichier pour elles seules ; l'app ne la lit pas. Absente
  /// des manifestes d'avant le 2026-12-22.
  final String? significantHash;

  /// Même fichier publié, avec son empreinte sans les données secondaires.
  ManifestFile withSignificantHash(String hash) => ManifestFile(
    url: url,
    contentHash: contentHash,
    sha256: sha256,
    size: size,
    uncompressedSize: uncompressedSize,
    publishedAt: publishedAt,
    significantHash: hash,
  );

  factory ManifestFile.fromJson(Map<String, Object?> json) => ManifestFile(
    url: _read<String>(json, 'url'),
    contentHash: _read<String>(json, 'contentHash'),
    sha256: _read<String>(json, 'sha256'),
    size: _readInt(json, 'size'),
    uncompressedSize: _readInt(json, 'uncompressedSize'),
    publishedAt: _readDate(json, 'publishedAt'),
    significantHash: _cast<String?>(json['significantHash'], 'significantHash'),
  );

  Map<String, Object?> toJson() => {
    'url': url,
    'contentHash': contentHash,
    'sha256': sha256,
    'size': size,
    'uncompressedSize': uncompressedSize,
    'publishedAt': publishedAt.toUtc().toIso8601String(),
    'significantHash': ?significantHash,
  };
}

T _read<T>(Map<String, Object?> json, String key) => _cast<T>(json[key], key);

T _cast<T>(Object? value, String key) {
  if (value is! T) {
    throw FormatException('Champ "$key" absent ou de type inattendu : $value');
  }
  return value;
}

int _readInt(Map<String, Object?> json, String key) => _read<int>(json, key);

DateTime _readDate(Map<String, Object?> json, String key) {
  final value = _read<String>(json, key);
  final date = DateTime.tryParse(value);
  if (date == null) {
    throw FormatException('Date invalide pour "$key" : $value');
  }
  return date.toUtc();
}
