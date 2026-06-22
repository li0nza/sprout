/// Pet-safety derived from a plant's toxicity prose (Wikipedia "Toxicity"
/// section). Tri-state so the UI can show a positive "safe" indicator, a
/// "toxic" warning, or nothing when there's no information.
enum PetToxicity { toxic, safe, unknown }

/// Classifies toxicity text for pets. Handles negation so "non-toxic to cats"
/// reads as safe rather than toxic (which contains the substring "toxic").
PetToxicity classifyPetToxicity(String? text) {
  if (text == null || text.trim().isEmpty) return PetToxicity.unknown;
  final t = text.toLowerCase();

  // Only relevant if pets/animals are mentioned.
  final mentionsAnimals = t.contains('cat') ||
      t.contains('dog') ||
      t.contains('pet') ||
      t.contains('animal');
  if (!mentionsAnimals) return PetToxicity.unknown;

  // Blank out negated phrases first, so a leftover "toxic"/"poison" means a
  // genuine (non-negated) toxic statement.
  final negated = t.replaceAll(
    RegExp(r'non[- ]?toxic|not toxic|non[- ]?poisonous|not poisonous|'
        r'harmless|pet[- ]?safe|safe for'),
    ' _safe_ ',
  );
  final hasToxic =
      RegExp(r'toxic|poison|oxalate|irritat').hasMatch(negated);
  if (hasToxic) return PetToxicity.toxic;

  final hasSafe = negated != t;
  return hasSafe ? PetToxicity.safe : PetToxicity.unknown;
}
