import 'dart:convert';
import 'dart:io';

import 'package:card_db_schema/card_db_schema.dart';

import 'card_db_build.dart';
import 'content_hash.dart';

/// Délai maximal avant de publier des changements secondaires (identifiants
/// Cardmarket, horodatages d'images) quand rien d'autre ne change : chaque
/// publication fait retélécharger le fichier entier à toutes les apps.
const maxSecondaryDelay = Duration(days: 7);

/// Résultat de la préparation d'une publication.
class PublishPlan {
  PublishPlan({required this.manifest, required this.uploads});

  final Manifest manifest;

  /// Fichiers compressés nouveaux, à téléverser à côté du manifeste.
  /// Les fichiers dont le contenu n'a pas changé ne sont pas listés : le
  /// manifeste continue de pointer vers leur version déjà publiée.
  final List<File> uploads;
}

/// Prépare la publication dans [outputDir] : compresse les fichiers dont le
/// contenu a changé depuis [previous], puis écrit `manifest.json` et
/// `uploads.txt` (noms des fichiers à téléverser, un par ligne).
///
/// [baseUrl] est l'adresse du dossier de publication, sans `/` final.
Future<PublishPlan> preparePublication({
  required BuildResult build,
  required Directory outputDir,
  required String baseUrl,
  required DateTime now,
  required DateTime scryfallUpdatedAt,
  Manifest? previous,
}) async {
  await outputDir.create(recursive: true);
  final reusable = previous?.schemaVersion == CardDatabase.currentSchemaVersion
      ? previous
      : null;
  final uploads = <File>[];

  Future<ManifestFile> entry(
    String slot,
    File source,
    ManifestFile? previousEntry,
  ) async {
    final (full: contentHash, :significant) = computeContentHashes(source);
    if (previousEntry != null) {
      if (previousEntry.contentHash == contentHash) {
        return previousEntry.withSignificantHash(significant);
      }
      if (previousEntry.significantHash == significant &&
          now.difference(previousEntry.publishedAt) < maxSecondaryDelay) {
        return previousEntry;
      }
    }
    final name = '$slot-${contentHash.substring(0, 16)}.sqlite.gz';
    final compressed = File('${outputDir.path}/$name');
    await source
        .openRead()
        .transform(GZipCodec(level: 9).encoder)
        .pipe(compressed.openWrite());
    uploads.add(compressed);
    return ManifestFile(
      url: '$baseUrl/$name',
      contentHash: contentHash,
      sha256: await computeFileSha256(compressed),
      size: await compressed.length(),
      uncompressedSize: await source.length(),
      publishedAt: now.toUtc(),
      significantHash: significant,
    );
  }

  final manifest = Manifest(
    schemaVersion: CardDatabase.currentSchemaVersion,
    generatedAt: now.toUtc(),
    scryfallUpdatedAt: scryfallUpdatedAt.toUtc(),
    base: await entry('base', build.base, reusable?.base),
    prices: await entry('prices', build.prices, reusable?.prices),
    packs: {
      for (final MapEntry(key: lang, value: file) in build.packs.entries)
        lang: await entry('pack_$lang', file, reusable?.packs[lang]),
    },
  );

  await File('${outputDir.path}/manifest.json').writeAsString(
    const JsonEncoder.withIndent('  ').convert(manifest.toJson()),
  );
  await File('${outputDir.path}/uploads.txt').writeAsString(
    uploads.map((f) => f.uri.pathSegments.last).map((n) => '$n\n').join(),
  );
  return PublishPlan(manifest: manifest, uploads: uploads);
}
