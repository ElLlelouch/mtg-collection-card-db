import 'package:card_db_schema/card_db_schema.dart';

/// Nom du manifeste dans la release.
const String manifestAssetName = 'manifest.json';

/// Fichiers de la release qui ne sont plus référencés, ni par le manifeste
/// [current], ni par le manifeste [previous].
///
/// Les fichiers du manifeste précédent sont conservés une génération de plus :
/// une app qui a lu l'ancien manifeste juste avant la publication peut encore
/// terminer son téléchargement.
List<String> assetsToDelete({
  required Iterable<String> assets,
  required Manifest current,
  Manifest? previous,
}) {
  final kept = {
    manifestAssetName,
    ..._fileNames(current),
    if (previous != null) ..._fileNames(previous),
  };
  return [
    for (final name in assets)
      if (!kept.contains(name)) name,
  ]..sort();
}

Iterable<String> _fileNames(Manifest manifest) => [
  manifest.base,
  manifest.prices,
  ...manifest.packs.values,
].map((file) => Uri.parse(file.url).pathSegments.last);
