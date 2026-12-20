/// Encodage des couleurs en masque de bits (W, U, B, R, G).
///
/// Une identité couleur est incluse dans une autre si
/// `(identite & ~autorisees) == 0`.
abstract final class ColorMask {
  static const int white = 1;
  static const int blue = 2;
  static const int black = 4;
  static const int red = 8;
  static const int green = 16;

  static const Map<String, int> _bySymbol = {
    'W': white,
    'U': blue,
    'B': black,
    'R': red,
    'G': green,
  };

  /// Symboles dans l'ordre WUBRG.
  static const List<String> symbols = ['W', 'U', 'B', 'R', 'G'];

  /// Convertit une liste de symboles Scryfall (`["W", "U"]`) en masque.
  /// Lève une [FormatException] sur un symbole inconnu.
  static int fromSymbols(Iterable<String> colorSymbols) {
    var mask = 0;
    for (final symbol in colorSymbols) {
      final bit = _bySymbol[symbol];
      if (bit == null) {
        throw FormatException('Symbole de couleur inconnu : $symbol');
      }
      mask |= bit;
    }
    return mask;
  }

  /// Convertit un masque en symboles, dans l'ordre WUBRG.
  static List<String> toSymbols(int mask) => [
    for (final symbol in symbols)
      if (mask & _bySymbol[symbol]! != 0) symbol,
  ];

  /// Vrai si toutes les couleurs de [mask] sont dans [allowed].
  static bool isSubsetOf(int mask, int allowed) => mask & ~allowed == 0;
}

/// Encodage des finitions d'une impression en masque de bits.
abstract final class FinishMask {
  static const int nonfoil = 1;
  static const int foil = 2;
  static const int etched = 4;

  static const Map<String, int> _byName = {
    'nonfoil': nonfoil,
    'foil': foil,
    'etched': etched,
  };

  /// Convertit la liste `finishes` de Scryfall en masque.
  /// Lève une [FormatException] sur une finition inconnue.
  static int fromNames(Iterable<String> finishes) {
    var mask = 0;
    for (final name in finishes) {
      final bit = _byName[name];
      if (bit == null) {
        throw FormatException('Finition inconnue : $name');
      }
      mask |= bit;
    }
    return mask;
  }

  static bool has(int mask, int finish) => mask & finish != 0;
}
