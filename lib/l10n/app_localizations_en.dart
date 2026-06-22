// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Sprout';

  @override
  String get gardenTitle => 'My Plants';

  @override
  String get gardenEmptyTitle => 'Your garden is empty';

  @override
  String get gardenEmptyBody =>
      'Scan a plant\'s QR code to add it and start tracking its care.';

  @override
  String get gardenScanFirst => 'Scan your first plant';

  @override
  String get scanTitle => 'Add a plant';

  @override
  String get scanHint => 'Point the camera at a plant QR code';

  @override
  String get scanManualLabel => 'Or enter a name';

  @override
  String get scanManualPlaceholder => 'e.g. Monstera deliciosa';

  @override
  String get scanLookup => 'Look up';

  @override
  String get scanSearching => 'Finding your plant…';

  @override
  String get detailAddToGarden => 'Add to My Plants';

  @override
  String get detailInGarden => 'In your garden';

  @override
  String get detailDescription => 'About';

  @override
  String get detailCare => 'Care';

  @override
  String get detailWateringSection => 'Watering';

  @override
  String get detailSunlightSection => 'Sunlight';

  @override
  String get detailPruningSection => 'Pruning';

  @override
  String get detailToxicitySection => 'Toxicity';

  @override
  String get detailToxicWarning => 'Toxic to pets';

  @override
  String get detailPetSafe => 'Safe for pets';

  @override
  String get detailSourcesLabel => 'Sources';

  @override
  String detailAlsoKnownAs(String names) {
    return 'Also known as $names';
  }

  @override
  String chipWatering(String value) {
    return 'Water: $value';
  }

  @override
  String chipSunlight(String value) {
    return 'Sun: $value';
  }

  @override
  String chipCareLevel(String value) {
    return 'Care: $value';
  }

  @override
  String chipCycle(String value) {
    return 'Cycle: $value';
  }

  @override
  String get logWatering => 'Watering';

  @override
  String get logFertilizing => 'Fertilizing';

  @override
  String get logLastWatered => 'Last watered';

  @override
  String get logLastFertilized => 'Last fertilized';

  @override
  String get logNever => 'Never';

  @override
  String get logWaterNow => 'Water now';

  @override
  String get logFertilizeNow => 'Fertilize now';

  @override
  String get logWaterEvery => 'Water every';

  @override
  String get logFertilizeEvery => 'Fertilize every';

  @override
  String logIntervalDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get logNeedsCare => 'Needs care';

  @override
  String logDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: 'Yesterday',
      zero: 'Today',
    );
    return '$_temp0';
  }

  @override
  String get logDueSoon => 'Due soon';

  @override
  String get logOverdue => 'Needs water';

  @override
  String get wateringFrequent => 'Frequent';

  @override
  String get wateringAverage => 'Average';

  @override
  String get wateringMinimum => 'Minimum';

  @override
  String get wateringNone => 'None';

  @override
  String get sunFullShade => 'Full shade';

  @override
  String get sunPartShade => 'Part shade';

  @override
  String get sunPartSun => 'Part sun';

  @override
  String get sunFullSun => 'Full sun';

  @override
  String get careEasy => 'Easy';

  @override
  String get careModerate => 'Moderate';

  @override
  String get careHigh => 'High';

  @override
  String get cyclePerennial => 'Perennial';

  @override
  String get cycleAnnual => 'Annual';

  @override
  String get cycleBiennial => 'Biennial';

  @override
  String get cycleBiannual => 'Biannual';

  @override
  String errorNotFound(String query) {
    return 'No plant found for \"$query\". Try another name.';
  }

  @override
  String get errorNetwork =>
      'Network problem. Check your connection and try again.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get actionRetry => 'Retry';

  @override
  String get actionRemove => 'Remove';

  @override
  String get removeConfirmTitle => 'Remove plant?';

  @override
  String removeConfirmBody(String name) {
    return '$name and its care log will be deleted.';
  }

  @override
  String get actionCancel => 'Cancel';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'System';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageDutch => 'Nederlands';

  @override
  String get snackAddedToGarden => 'Added to your garden';

  @override
  String get snackWatered => 'Marked as watered';

  @override
  String get snackFertilized => 'Marked as fertilized';

  @override
  String get snackRemoved => 'Plant removed';

  @override
  String get notifTestSent => 'Test reminder in 5s';

  @override
  String get notifWaterTitle => 'Time to water 🌿';

  @override
  String notifWaterBody(String name) {
    return '$name needs watering today';
  }

  @override
  String notifWaterBodyMany(int count, String names) {
    return '$count plants need water: $names';
  }

  @override
  String get notifFertTitle => 'Time to fertilize 🌱';

  @override
  String notifFertBody(String name) {
    return '$name needs fertilizing today';
  }

  @override
  String notifFertBodyMany(int count, String names) {
    return '$count plants need fertilizing: $names';
  }
}
