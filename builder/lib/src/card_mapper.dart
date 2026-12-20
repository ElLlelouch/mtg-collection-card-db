import 'dart:convert';

import 'package:card_db_schema/card_db_schema.dart';
import 'package:drift/drift.dart';

import 'json_access.dart';

/// Langues pour lesquelles un pack est publié (codes Scryfall).
/// Les impressions des autres langues (phyrexian, langues de fantaisie…)
/// restent dans la base anglaise.
const Set<String> packLanguages = {
  'de',
  'es',
  'fr',
  'it',
  'ja',
  'ko',
  'pt',
  'ru',
  'zhs',
  'zht',
};

/// Mises en page Scryfall des objets non jouables (masqués par défaut).
const Set<String> extraLayouts = {
  'art_series',
  'double_faced_token',
  'emblem',
  'planar',
  'scheme',
  'token',
  'vanguard',
};

/// Identifiant Oracle d'une impression : celui de l'objet, ou celui de sa
/// première face (cartes réversibles). `null` si aucun n'est présent.
String? oracleIdOf(JsonObject card) =>
    card.strOrNull('oracle_id') ??
    card.objects('card_faces').firstOrNull?.strOrNull('oracle_id');

/// Clé (extension, numéro de collection) d'une impression.
(String, String) printingKeyOf(JsonObject card) =>
    (card.str('set'), card.str('collector_number'));

/// Ligne `oracle_cards` construite à partir d'une impression.
OracleCardsCompanion mapOracleCard(JsonObject card, String oracleId) {
  final faces = card.objects('card_faces');
  final layout = card.str('layout');
  return OracleCardsCompanion.insert(
    oracleId: oracleId,
    name: card.str('name'),
    layout: layout,
    manaCost: Value(
      card.strOrNull('mana_cost') ?? _joinFaces(faces, 'mana_cost', ' // '),
    ),
    cmc: card.numOrNull('cmc')?.toDouble() ?? 0,
    typeLine:
        card.strOrNull('type_line') ??
        _joinFaces(faces, 'type_line', ' // ') ??
        '',
    oracleText: Value(
      card.strOrNull('oracle_text') ??
          _joinFaces(faces, 'oracle_text', '\n//\n'),
    ),
    colors: ColorMask.fromSymbols(
      card.has('colors')
          ? card.strings('colors')
          : faces.expand((f) => f.strings('colors')),
    ),
    colorIdentity: ColorMask.fromSymbols(card.strings('color_identity')),
    keywords: jsonEncode(card.strings('keywords')),
    legalities: jsonEncode(compactLegalities(card.objOrNull('legalities'))),
    power: Value(card.strOrNull('power')),
    toughness: Value(card.strOrNull('toughness')),
    loyalty: Value(card.strOrNull('loyalty')),
    defense: Value(card.strOrNull('defense')),
    faces: Value(
      faces.isEmpty
          ? null
          : jsonEncode([
              for (final face in faces)
                _withoutNulls({
                  'name': face.strOrNull('name'),
                  'mana_cost': face.strOrNull('mana_cost'),
                  'type_line': face.strOrNull('type_line'),
                  'oracle_text': face.strOrNull('oracle_text'),
                  'colors': face.has('colors') ? face.strings('colors') : null,
                  'power': face.strOrNull('power'),
                  'toughness': face.strOrNull('toughness'),
                  'loyalty': face.strOrNull('loyalty'),
                  'defense': face.strOrNull('defense'),
                }),
            ]),
    ),
    isExtra: extraLayouts.contains(layout),
    reserved: card.boolOr('reserved', false),
    gameChanger: card.boolOr('game_changer', false),
  );
}

/// Légalités sans les formats `not_legal` (un format absent signifie « non
/// légal »). Divise par plusieurs fois la place prise par cette colonne.
Map<String, String> compactLegalities(JsonObject? legalities) => {
  for (final MapEntry(:key, :value) in (legalities?.raw ?? const {}).entries)
    if (value is String && value != 'not_legal') key: value,
};

/// Ligne `printings` construite à partir d'une impression.
PrintingsCompanion mapPrinting(JsonObject card, String oracleId) {
  final faces = card.objects('card_faces');
  final frameEffects = card.strings('frame_effects');
  final promoTypes = card.strings('promo_types');
  return PrintingsCompanion.insert(
    scryfallId: card.str('id'),
    oracleId: oracleId,
    setCode: card.str('set'),
    collectorNumber: card.str('collector_number'),
    lang: card.str('lang'),
    rarity: card.str('rarity'),
    artist: Value(
      card.strOrNull('artist') ?? faces.firstOrNull?.strOrNull('artist'),
    ),
    finishes: FinishMask.fromNames(card.strings('finishes')),
    releasedAt: card.str('released_at'),
    imageStatus: card.str('image_status'),
    imageUri: Value(
      _normalImage(card) ?? (faces.isEmpty ? null : _normalImage(faces.first)),
    ),
    printedName: Value(
      card.strOrNull('printed_name') ??
          _joinFaces(faces, 'printed_name', ' // '),
    ),
    printedTypeLine: Value(
      card.strOrNull('printed_type_line') ??
          _joinFaces(faces, 'printed_type_line', ' // '),
    ),
    printedText: Value(
      card.strOrNull('printed_text') ??
          _joinFaces(faces, 'printed_text', '\n//\n'),
    ),
    flavorText: Value(
      card.strOrNull('flavor_text') ??
          _joinFaces(faces, 'flavor_text', '\n//\n'),
    ),
    faces: Value(
      faces.isEmpty
          ? null
          : jsonEncode([
              for (final face in faces)
                _withoutNulls({
                  'name': face.strOrNull('name'),
                  'printed_name': face.strOrNull('printed_name'),
                  'printed_type_line': face.strOrNull('printed_type_line'),
                  'printed_text': face.strOrNull('printed_text'),
                  'flavor_text': face.strOrNull('flavor_text'),
                  'artist': face.strOrNull('artist'),
                  'image_uri': _normalImage(face),
                }),
            ]),
    ),
    borderColor: card.str('border_color'),
    frame: card.str('frame'),
    frameEffects: Value(frameEffects.isEmpty ? null : jsonEncode(frameEffects)),
    promoTypes: Value(promoTypes.isEmpty ? null : jsonEncode(promoTypes)),
    fullArt: card.boolOr('full_art', false),
    promo: card.boolOr('promo', false),
    cardmarketId: Value(card.intOrNull('cardmarket_id')),
  );
}

/// Prix d'une impression, ou `null` si Scryfall n'en donne aucun.
PriceEntry? mapPrices(JsonObject card) {
  final prices = card.objOrNull('prices');
  if (prices == null) return null;
  final entry = PriceEntry(
    scryfallId: card.str('id'),
    eur: parseCents(prices.strOrNull('eur')),
    eurFoil: parseCents(prices.strOrNull('eur_foil')),
    eurEtched: parseCents(prices.strOrNull('eur_etched')),
    usd: parseCents(prices.strOrNull('usd')),
    usdFoil: parseCents(prices.strOrNull('usd_foil')),
    usdEtched: parseCents(prices.strOrNull('usd_etched')),
  );
  final hasAny = [
    entry.eur,
    entry.eurFoil,
    entry.eurEtched,
    entry.usd,
    entry.usdFoil,
    entry.usdEtched,
  ].any((p) => p != null);
  return hasAny ? entry : null;
}

/// Ligne `rulings` construite à partir d'un objet ruling Scryfall.
RulingsCompanion mapRuling(JsonObject ruling) => RulingsCompanion.insert(
  oracleId: ruling.str('oracle_id'),
  source: ruling.str('source'),
  publishedAt: ruling.str('published_at'),
  comment: ruling.str('comment'),
);

String? _normalImage(JsonObject object) =>
    object.objOrNull('image_uris')?.strOrNull('normal');

String? _joinFaces(List<JsonObject> faces, String key, String separator) {
  final values = [for (final face in faces) ?face.strOrNull(key)];
  return values.isEmpty ? null : values.join(separator);
}

Map<String, Object> _withoutNulls(Map<String, Object?> map) => {
  for (final entry in map.entries) entry.key: ?entry.value,
};
