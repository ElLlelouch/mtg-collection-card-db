/// Dollars pour un euro dans le fichier des taux de référence de la Banque
/// centrale européenne
/// (https://www.ecb.europa.eu/stats/eurofxref/eurofxref-daily.xml), ou `null`
/// si le taux est absent ou illisible. La BCE demande à être citée comme
/// source.
double? readUsdPerEur(String xml) {
  final match = RegExp(r"""currency=['"]USD['"]\s+rate=['"]([0-9.]+)['"]""")
      .firstMatch(xml);
  final rate = double.tryParse(match?.group(1) ?? '');
  return rate == null || rate <= 0 ? null : rate;
}
