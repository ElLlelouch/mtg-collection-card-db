import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';
import 'package:card_db_builder/card_db_builder.dart';
import 'package:card_db_schema/card_db_schema.dart';

/// Affiche, un par ligne, les fichiers de la release à supprimer après une
/// publication.
///
/// La liste des fichiers actuellement dans la release est lue sur l'entrée
/// standard (un nom par ligne).
Future<void> main(List<String> arguments) async {
  final parser = ArgParser()
    ..addOption('current', mandatory: true, help: 'Manifeste publié.')
    ..addOption('previous', help: 'Manifeste de la publication précédente.');
  final ArgResults args;
  try {
    args = parser.parse(arguments);
  } on FormatException catch (e) {
    stderr
      ..writeln(e.message)
      ..writeln(parser.usage);
    exitCode = 64;
    return;
  }

  Future<Manifest> read(String path) async => Manifest.fromJson(
    jsonDecode(await File(path).readAsString()) as Map<String, Object?>,
  );

  final previousPath = args.option('previous');
  final assets = await stdin
      .transform(utf8.decoder)
      .transform(const LineSplitter())
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();
  final toDelete = assetsToDelete(
    assets: assets,
    current: await read(args.option('current')!),
    previous: previousPath != null && File(previousPath).existsSync()
        ? await read(previousPath)
        : null,
  );
  toDelete.forEach(stdout.writeln);
}
