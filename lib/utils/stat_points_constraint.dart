/// Utilitaires pour appliquer les contraintes de points INS/MV v3 :
/// total fixe (ex. 18 pour joueur, 14 pour PNJ), min/max par caractéristique (1–5).
/// Lorsqu'une caractéristique est modifiée, les autres sont redistribuées pour respecter le total.

/// Applique la modification d'une caractéristique et redistribue les points
/// pour que la somme reste égale à [totalPoints], chaque valeur restant entre [minValue] et [maxValue].
/// [statNames] doit contenir toutes les caractéristiques (ex. Force, Volonté, …).
/// Retourne une nouvelle map (ne modifie pas [current]).
Map<String, int> applyStatChange(
  Map<String, int> current,
  String editedStat,
  int newValue,
  List<String> statNames,
  int totalPoints,
  int minValue,
  int maxValue,
) {
  newValue = newValue.clamp(minValue, maxValue);
  final others = statNames.where((s) => s != editedStat).toList();
  if (others.isEmpty) return {editedStat: newValue};

  int remainingPoints = totalPoints - newValue;
  final nOthers = others.length;
  final minOthersSum = nOthers * minValue;
  final maxOthersSum = nOthers * maxValue;

  if (remainingPoints < minOthersSum || remainingPoints > maxOthersSum) {
    newValue = (totalPoints - maxOthersSum).clamp(minValue, maxValue);
    remainingPoints = totalPoints - newValue;
  }

  final newOthers = <String, int>{};
  for (final s in others) {
    newOthers[s] = (current[s] ?? minValue).clamp(minValue, maxValue);
  }

  int currentOthersSum = newOthers.values.reduce((a, b) => a + b);
  int delta = remainingPoints - currentOthersSum;

  while (delta != 0) {
    if (delta > 0) {
      final canRaise = others.where((s) => newOthers[s]! < maxValue).toList();
      if (canRaise.isEmpty) break;
      canRaise.sort((a, b) => (newOthers[a]!).compareTo(newOthers[b]!));
      final s = canRaise.first;
      newOthers[s] = newOthers[s]! + 1;
      delta--;
    } else {
      final canLower = others.where((s) => newOthers[s]! > minValue).toList();
      if (canLower.isEmpty) break;
      canLower.sort((a, b) => (newOthers[b]!).compareTo(newOthers[a]!));
      final s = canLower.first;
      newOthers[s] = newOthers[s]! - 1;
      delta++;
    }
  }

  return {editedStat: newValue, ...newOthers};
}

/// Plage min autorisée pour une caractéristique (les autres pouvant être entre minValue et maxValue).
int minAllowedForStat(
  String statName,
  List<String> statNames,
  int totalPoints,
  int minValue,
  int maxValue,
) {
  final nOthers = statNames.where((s) => s != statName).length;
  if (nOthers == 0) return minValue;
  return (totalPoints - nOthers * maxValue).clamp(minValue, maxValue);
}

/// Plage max autorisée pour une caractéristique.
int maxAllowedForStat(
  String statName,
  List<String> statNames,
  int totalPoints,
  int minValue,
  int maxValue,
) {
  final nOthers = statNames.where((s) => s != statName).length;
  if (nOthers == 0) return maxValue;
  return (totalPoints - nOthers * minValue).clamp(minValue, maxValue);
}
