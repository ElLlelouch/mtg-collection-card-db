import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';
import 'package:card_db_builder/card_db_builder.dart';
import 'package:card_db_schema/card_db_schema.dart';

/// Construit la base de cartes et prépare sa publication.
///
/// Exemple :
/// dart run card_db_builder:build_card_db
///   --download-prefix https://github.com/OWNER/REPO/releases/download
///
/// Les fichiers sont publiés dans la release [CardDatabase.releaseTag] :
/// leur adresse est `<download-prefix>/<tag>/<fichier>`.
Future<void> main(List<String> arguments) async {
  final parser = ArgParser()
    ..addOption(
      'download-prefix',
      help:
          'Préfixe des adresses de téléchargement des releases, '
          'sans / final (la release est ajoutée automatiquement).',
    )
    ..addFlag(
      'print-release-tag',
      negatable: false,
      help: 'Affiche le tag de release du schéma courant et s\'arrête.',
    )
    ..addOption(
      'work-dir',
      defaultsTo: 'work',
      help: 'Dossier des téléchargements et des fichiers SQLite.',
    )
    ..addOption(
      'out-dir',
      defaultsTo: 'out',
      help: 'Dossier des fichiers à publier.',
    )
    ..addOption(
      'previous-manifest',
      help: 'Manifeste actuellement publié (fichiers inchangés réutilisés).',
    )
    ..addOption(
      'cards-file',
      help: 'Fichier all_cards local (JSONL gzip) au lieu du téléchargement.',
    )
    ..addOption(
      'rulings-file',
      help: 'Fichier rulings local (JSONL gzip) au lieu du téléchargement.',
    )
    ..addOption(
      'scryfall-updated-at',
      help: 'Date des fichiers locaux (ISO 8601), requise avec --cards-file.',
    )
    ..addOption(
      'cardmarket-price-guide',
      help:
          'Guide des prix Cardmarket local (JSON). Sans cette option, le '
          'fichier de prix ne contient que les prix Scryfall.',
    )
    ..addOption(
      'ecb-rates',
      help:
          'Taux de référence de la BCE (XML), pour noter la valeur de l\'euro '
          'en dollars.',
    )
    ..addOption(
      'user-agent',
      defaultsTo: 'MTGCollectionCardDb/1.0',
      help: 'User-Agent envoyé à Scryfall.',
    )
    ..addFlag('help', abbr: 'h', negatable: false);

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
  if (args.flag('help')) {
    stdout.writeln(parser.usage);
    return;
  }
  if (args.flag('print-release-tag')) {
    stdout.writeln(CardDatabase.releaseTag);
    return;
  }
  final downloadPrefix = args.option('download-prefix');
  if (downloadPrefix == null) {
    stderr
      ..writeln('Option obligatoire manquante : --download-prefix')
      ..writeln(parser.usage);
    exitCode = 64;
    return;
  }

  final workDir = Directory(args.option('work-dir')!);
  final outDir = Directory(args.option('out-dir')!);
  final cardsPath = args.option('cards-file');
  final rulingsPath = args.option('rulings-file');

  File cards;
  File rulings;
  DateTime scryfallUpdatedAt;
  if (cardsPath != null || rulingsPath != null) {
    final updatedAt = args.option('scryfall-updated-at');
    if (cardsPath == null || rulingsPath == null || updatedAt == null) {
      stderr.writeln(
        '--cards-file, --rulings-file et --scryfall-updated-at '
        'doivent être fournis ensemble.',
      );
      exitCode = 64;
      return;
    }
    cards = File(cardsPath);
    rulings = File(rulingsPath);
    scryfallUpdatedAt = DateTime.parse(updatedAt).toUtc();
  } else {
    final client = ScryfallClient(userAgent: args.option('user-agent')!);
    try {
      final bulk = await client.listBulkFiles();
      final allCards = bulk['all_cards'];
      final allRulings = bulk['rulings'];
      if (allCards == null || allRulings == null) {
        throw StateError('Fichiers bulk all_cards ou rulings introuvables.');
      }
      cards = File('${workDir.path}/all_cards.jsonl.gz');
      rulings = File('${workDir.path}/rulings.jsonl.gz');
      stdout.writeln('Téléchargement de ${allCards.downloadUri}…');
      await client.download(allCards.downloadUri, cards);
      stdout.writeln('Téléchargement de ${allRulings.downloadUri}…');
      await client.download(allRulings.downloadUri, rulings);
      scryfallUpdatedAt = allCards.updatedAt;
    } finally {
      client.close();
    }
  }

  Manifest? previous;
  final previousPath = args.option('previous-manifest');
  if (previousPath != null && File(previousPath).existsSync()) {
    previous = Manifest.fromJson(
      jsonDecode(await File(previousPath).readAsString())
          as Map<String, Object?>,
    );
  }

  // Un guide absent ou illisible ne bloque pas la mise à jour : la base est
  // publiée avec les seuls prix Scryfall.
  File? cardmarketGuide;
  if (args.option('cardmarket-price-guide') case final path?) {
    final file = File(path);
    if (await file.exists() && await file.length() > 0) {
      cardmarketGuide = file;
    } else {
      stderr.writeln('Guide des prix Cardmarket absent ou vide : ignoré.');
    }
  }

  // Sans taux, l'app ne compte pas les prix connus seulement dans l'autre
  // devise.
  double? usdPerEur;
  if (args.option('ecb-rates') case final path?) {
    final file = File(path);
    if (await file.exists()) {
      usdPerEur = readUsdPerEur(await file.readAsString());
    }
    if (usdPerEur == null) stderr.writeln('Taux de la BCE absent : ignoré.');
  }

  Future<BuildResult> build(File? guide) => buildCardDb(
    allCards: cards,
    rulings: rulings,
    cardmarketPriceGuide: guide,
    usdPerEur: usdPerEur,
    outputDir: Directory('${workDir.path}/build'),
    scryfallUpdatedAt: scryfallUpdatedAt,
    log: stdout.writeln,
  );

  final stopwatch = Stopwatch()..start();
  BuildResult result;
  try {
    result = await build(cardmarketGuide);
  } on FormatException catch (e) {
    if (cardmarketGuide == null) rethrow;
    stderr.writeln(
      'Guide des prix Cardmarket illisible (${e.message}) : ignoré.',
    );
    result = await build(null);
  }
  stdout.writeln(
    'Construction terminée en ${stopwatch.elapsed} : ${result.stats}',
  );

  final plan = await preparePublication(
    build: result,
    outputDir: outDir,
    baseUrl: '$downloadPrefix/${CardDatabase.releaseTag}',
    now: DateTime.now().toUtc(),
    scryfallUpdatedAt: scryfallUpdatedAt,
    previous: previous,
  );
  stdout.writeln(
    'Fichiers à publier : ${plan.uploads.length} '
    '(${plan.uploads.map((f) => f.uri.pathSegments.last).join(', ')})',
  );
}
