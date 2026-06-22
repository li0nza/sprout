import 'package:flutter_test/flutter_test.dart';
import 'package:plant/core/care/pet_toxicity.dart';

void main() {
  group('classifyPetToxicity', () {
    test('unknown when no text or no animals mentioned', () {
      expect(classifyPetToxicity(null), PetToxicity.unknown);
      expect(classifyPetToxicity('A flowering plant of the family Araceae.'),
          PetToxicity.unknown);
    });

    test('toxic when toxic to pets', () {
      expect(
        classifyPetToxicity('Mildly toxic to cats and dogs; contains calcium '
            'oxalate crystals.'),
        PetToxicity.toxic,
      );
    });

    test('safe when explicitly non-toxic to pets', () {
      expect(
        classifyPetToxicity('This plant is non-toxic to cats and dogs.'),
        PetToxicity.safe,
      );
      expect(
        classifyPetToxicity('Considered pet-safe and harmless to animals.'),
        PetToxicity.safe,
      );
    });

    test('still toxic when non-toxic to humans but toxic to pets', () {
      expect(
        classifyPetToxicity(
            'Non-toxic to humans but toxic to cats if ingested.'),
        PetToxicity.toxic,
      );
    });
  });
}
