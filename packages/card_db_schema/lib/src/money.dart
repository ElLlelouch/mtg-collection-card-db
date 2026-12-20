/// Convertit un prix Scryfall (chaîne décimale, par exemple `"1.92"`) en
/// centimes entiers, sans passer par un nombre à virgule flottante.
///
/// Renvoie `null` si [value] est `null`. Lève une [FormatException] si la
/// chaîne n'est pas un prix positif avec au plus deux décimales.
int? parseCents(String? value) {
  if (value == null) return null;
  final match = _pricePattern.firstMatch(value);
  if (match == null) {
    throw FormatException('Prix invalide : "$value"');
  }
  final units = int.parse(match.group(1)!);
  final decimals = (match.group(2) ?? '').padRight(2, '0');
  return units * 100 + int.parse(decimals);
}

final RegExp _pricePattern = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$');
