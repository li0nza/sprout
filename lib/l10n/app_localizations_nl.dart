// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Sprout';

  @override
  String get gardenTitle => 'Mijn planten';

  @override
  String get gardenEmptyTitle => 'Je tuin is leeg';

  @override
  String get gardenEmptyBody =>
      'Scan de QR-code van een plant om hem toe te voegen en de verzorging bij te houden.';

  @override
  String get gardenScanFirst => 'Scan je eerste plant';

  @override
  String get scanTitle => 'Plant toevoegen';

  @override
  String get scanHint => 'Richt de camera op een plant-QR-code';

  @override
  String get scanManualLabel => 'Of voer een naam in';

  @override
  String get scanManualPlaceholder => 'bijv. Monstera deliciosa';

  @override
  String get scanLookup => 'Zoeken';

  @override
  String get scanSearching => 'Je plant zoeken…';

  @override
  String get detailAddToGarden => 'Aan mijn planten toevoegen';

  @override
  String get detailInGarden => 'In je tuin';

  @override
  String get detailDescription => 'Over';

  @override
  String get detailCare => 'Verzorging';

  @override
  String get detailWateringSection => 'Water geven';

  @override
  String get detailSunlightSection => 'Zonlicht';

  @override
  String get detailPruningSection => 'Snoeien';

  @override
  String get detailToxicitySection => 'Giftigheid';

  @override
  String get detailToxicWarning => 'Giftig voor huisdieren';

  @override
  String get detailPetSafe => 'Veilig voor huisdieren';

  @override
  String get detailSourcesLabel => 'Bronnen';

  @override
  String detailAlsoKnownAs(String names) {
    return 'Ook bekend als $names';
  }

  @override
  String chipWatering(String value) {
    return 'Water: $value';
  }

  @override
  String chipSunlight(String value) {
    return 'Zon: $value';
  }

  @override
  String chipCareLevel(String value) {
    return 'Verzorging: $value';
  }

  @override
  String chipCycle(String value) {
    return 'Cyclus: $value';
  }

  @override
  String get logWatering => 'Water geven';

  @override
  String get logFertilizing => 'Bemesten';

  @override
  String get logLastWatered => 'Laatst water gegeven';

  @override
  String get logLastFertilized => 'Laatst bemest';

  @override
  String get logNever => 'Nooit';

  @override
  String get logWaterNow => 'Nu water geven';

  @override
  String get logFertilizeNow => 'Nu bemesten';

  @override
  String get logWaterEvery => 'Water geven elke';

  @override
  String get logFertilizeEvery => 'Bemesten elke';

  @override
  String logIntervalDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get logNeedsCare => 'Heeft verzorging nodig';

  @override
  String logDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen geleden',
      one: 'Gisteren',
      zero: 'Vandaag',
    );
    return '$_temp0';
  }

  @override
  String get logDueSoon => 'Binnenkort nodig';

  @override
  String get logOverdue => 'Heeft water nodig';

  @override
  String get wateringFrequent => 'Vaak';

  @override
  String get wateringAverage => 'Gemiddeld';

  @override
  String get wateringMinimum => 'Minimaal';

  @override
  String get wateringNone => 'Geen';

  @override
  String get sunFullShade => 'Volledige schaduw';

  @override
  String get sunPartShade => 'Halfschaduw';

  @override
  String get sunPartSun => 'Halve zon';

  @override
  String get sunFullSun => 'Volle zon';

  @override
  String get careEasy => 'Makkelijk';

  @override
  String get careModerate => 'Gemiddeld';

  @override
  String get careHigh => 'Veeleisend';

  @override
  String get cyclePerennial => 'Overblijvend';

  @override
  String get cycleAnnual => 'Eenjarig';

  @override
  String get cycleBiennial => 'Tweejarig';

  @override
  String get cycleBiannual => 'Halfjaarlijks';

  @override
  String errorNotFound(String query) {
    return 'Geen plant gevonden voor \"$query\". Probeer een andere naam.';
  }

  @override
  String get errorNetwork =>
      'Netwerkprobleem. Controleer je verbinding en probeer opnieuw.';

  @override
  String get errorGeneric => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get actionRetry => 'Opnieuw';

  @override
  String get actionRemove => 'Verwijderen';

  @override
  String get removeConfirmTitle => 'Plant verwijderen?';

  @override
  String removeConfirmBody(String name) {
    return '$name en het verzorgingslogboek worden verwijderd.';
  }

  @override
  String get actionCancel => 'Annuleren';

  @override
  String get language => 'Taal';

  @override
  String get languageSystem => 'Systeem';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageDutch => 'Nederlands';

  @override
  String get snackAddedToGarden => 'Toegevoegd aan je tuin';

  @override
  String get snackWatered => 'Gemarkeerd als water gegeven';

  @override
  String get snackFertilized => 'Gemarkeerd als bemest';

  @override
  String get snackRemoved => 'Plant verwijderd';

  @override
  String get notifTestSent => 'Testmelding over 5s';

  @override
  String get notifWaterTitle => 'Tijd om water te geven 🌿';

  @override
  String notifWaterBody(String name) {
    return '$name heeft vandaag water nodig';
  }

  @override
  String notifWaterBodyMany(int count, String names) {
    return '$count planten hebben water nodig: $names';
  }

  @override
  String get notifFertTitle => 'Tijd om te bemesten 🌱';

  @override
  String notifFertBody(String name) {
    return '$name heeft vandaag mest nodig';
  }

  @override
  String notifFertBodyMany(int count, String names) {
    return '$count planten hebben mest nodig: $names';
  }
}
