import 'dart:convert';
import 'dart:io';

import 'package:card_db_schema/card_db_schema.dart';

/// Adresse publique du guide des prix Cardmarket pour Magic (jeu n° 1),
/// mis à jour une fois par jour.
///
/// Téléchargé chaque jour par `.github/workflows/build-card-db.yml` (accord
/// écrit du support Cardmarket, 2026-12-24 : citer Cardmarket dans l'app).
const cardmarketPriceGuideUri =
    'https://downloads.s3.cardmarket.com/productCatalog/priceGuide/price_guide_1.json';

/// Guide des prix Cardmarket lu et réduit aux produits utiles.
class CardmarketPriceGuide {
  CardmarketPriceGuide({required this.createdAt, required this.prices});

  /// Date de création du guide (champ `createdAt`), ou `null` si absente.
  final DateTime? createdAt;

  /// Prix par identifiant de produit Cardmarket (`idProduct`).
  final Map<int, CardmarketPrice> prices;
}

/// Lit le guide des prix Cardmarket [file] (JSON) et ne garde que les
/// produits dont l'identifiant figure dans [wantedIds] (les `cardmarket_id`
/// des impressions de la base) et qui ont au moins un prix.
///
/// Format (constaté le 2026-12-20) : `{"version": 1, "createdAt": "…",
/// "priceGuides": [{"idProduct": 1, "trend": 0.07, "low": 0.02,
/// "trend-foil": 0.35, "low-foil": 0.05, …}, …]}`, prix en euros.
///
/// Lève une [FormatException] si le fichier n'a pas ce format.
Future<CardmarketPriceGuide> readCardmarketPriceGuide(
  File file, {
  required Set<int> wantedIds,
}) async {
  final Object? json = jsonDecode(await file.readAsString());
  if (json is! Map<String, Object?> || json['priceGuides'] is! List) {
    throw const FormatException(
      'Guide des prix Cardmarket : liste « priceGuides » absente.',
    );
  }
  final createdAt = json['createdAt'];
  final prices = <int, CardmarketPrice>{};
  for (final entry in json['priceGuides']! as List) {
    if (entry is! Map<String, Object?>) continue;
    final id = entry['idProduct'];
    if (id is! int || !wantedIds.contains(id)) continue;
    final price = CardmarketPrice(
      cardmarketId: id,
      trend: euroCents(entry['trend']),
      trendFoil: euroCents(entry['trend-foil']),
      low: euroCents(entry['low']),
      lowFoil: euroCents(entry['low-foil']),
    );
    if (price.trend == null &&
        price.trendFoil == null &&
        price.low == null &&
        price.lowFoil == null) {
      continue;
    }
    prices[id] = price;
  }
  return CardmarketPriceGuide(
    createdAt: createdAt is String ? DateTime.tryParse(createdAt) : null,
    prices: prices,
  );
}

/// Convertit un prix en euros (nombre JSON) en centimes. `null` si la
/// valeur est absente ou n'est pas un nombre ; un prix nul ou négatif n'a
/// pas de sens et est traité comme absent.
int? euroCents(Object? value) {
  if (value is! num || !value.isFinite || value <= 0) return null;
  return (value * 100).round();
}
