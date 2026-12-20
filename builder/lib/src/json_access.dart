/// Accès typé à un objet JSON décodé. Lève une [FormatException] qui nomme
/// le champ fautif quand le type ne correspond pas.
extension type const JsonObject(Map<String, Object?> raw) {
  String str(String key) => _as<String>(key);

  String? strOrNull(String key) => _asOrNull<String>(key);

  bool boolOr(String key, bool fallback) => _asOrNull<bool>(key) ?? fallback;

  num? numOrNull(String key) => _asOrNull<num>(key);

  int? intOrNull(String key) => _asOrNull<int>(key);

  List<Object?>? listOrNull(String key) => _asOrNull<List<Object?>>(key);

  List<String> strings(String key) => [
    for (final value in listOrNull(key) ?? const <Object?>[])
      if (value is String)
        value
      else
        throw FormatException('Élément non textuel dans "$key" : $value'),
  ];

  JsonObject? objOrNull(String key) {
    final value = _asOrNull<Map<String, Object?>>(key);
    return value == null ? null : JsonObject(value);
  }

  List<JsonObject> objects(String key) => [
    for (final value in listOrNull(key) ?? const <Object?>[])
      if (value is Map<String, Object?>)
        JsonObject(value)
      else
        throw FormatException('Élément non objet dans "$key" : $value'),
  ];

  bool has(String key) => raw[key] != null;

  T _as<T>(String key) {
    final value = raw[key];
    if (value is! T) {
      throw FormatException(
        'Champ "$key" absent ou de type inattendu ($value) '
        'dans l\'objet ${raw['id'] ?? ''}',
      );
    }
    return value;
  }

  T? _asOrNull<T extends Object>(String key) {
    final value = raw[key];
    if (value == null) return null;
    if (value is! T) {
      throw FormatException(
        'Champ "$key" de type inattendu ($value) dans l\'objet ${raw['id'] ?? ''}',
      );
    }
    return value;
  }
}
