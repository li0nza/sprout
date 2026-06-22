import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_nl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('nl'),
  ];

  /// Application name
  ///
  /// In en, this message translates to:
  /// **'Sprout'**
  String get appTitle;

  /// No description provided for @gardenTitle.
  ///
  /// In en, this message translates to:
  /// **'My Plants'**
  String get gardenTitle;

  /// No description provided for @gardenEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your garden is empty'**
  String get gardenEmptyTitle;

  /// No description provided for @gardenEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Scan a plant\'s QR code to add it and start tracking its care.'**
  String get gardenEmptyBody;

  /// No description provided for @gardenScanFirst.
  ///
  /// In en, this message translates to:
  /// **'Scan your first plant'**
  String get gardenScanFirst;

  /// No description provided for @scanTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a plant'**
  String get scanTitle;

  /// No description provided for @scanHint.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at a plant QR code'**
  String get scanHint;

  /// No description provided for @scanManualLabel.
  ///
  /// In en, this message translates to:
  /// **'Or enter a name'**
  String get scanManualLabel;

  /// No description provided for @scanManualPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'e.g. Monstera deliciosa'**
  String get scanManualPlaceholder;

  /// No description provided for @scanLookup.
  ///
  /// In en, this message translates to:
  /// **'Look up'**
  String get scanLookup;

  /// No description provided for @scanSearching.
  ///
  /// In en, this message translates to:
  /// **'Finding your plant…'**
  String get scanSearching;

  /// No description provided for @detailAddToGarden.
  ///
  /// In en, this message translates to:
  /// **'Add to My Plants'**
  String get detailAddToGarden;

  /// No description provided for @detailInGarden.
  ///
  /// In en, this message translates to:
  /// **'In your garden'**
  String get detailInGarden;

  /// No description provided for @detailDescription.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get detailDescription;

  /// No description provided for @detailCare.
  ///
  /// In en, this message translates to:
  /// **'Care'**
  String get detailCare;

  /// No description provided for @detailWateringSection.
  ///
  /// In en, this message translates to:
  /// **'Watering'**
  String get detailWateringSection;

  /// No description provided for @detailSunlightSection.
  ///
  /// In en, this message translates to:
  /// **'Sunlight'**
  String get detailSunlightSection;

  /// No description provided for @detailPruningSection.
  ///
  /// In en, this message translates to:
  /// **'Pruning'**
  String get detailPruningSection;

  /// No description provided for @detailToxicitySection.
  ///
  /// In en, this message translates to:
  /// **'Toxicity'**
  String get detailToxicitySection;

  /// No description provided for @detailToxicWarning.
  ///
  /// In en, this message translates to:
  /// **'Toxic to pets'**
  String get detailToxicWarning;

  /// No description provided for @detailPetSafe.
  ///
  /// In en, this message translates to:
  /// **'Safe for pets'**
  String get detailPetSafe;

  /// No description provided for @detailSourcesLabel.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get detailSourcesLabel;

  /// No description provided for @detailAlsoKnownAs.
  ///
  /// In en, this message translates to:
  /// **'Also known as {names}'**
  String detailAlsoKnownAs(String names);

  /// No description provided for @chipWatering.
  ///
  /// In en, this message translates to:
  /// **'Water: {value}'**
  String chipWatering(String value);

  /// No description provided for @chipSunlight.
  ///
  /// In en, this message translates to:
  /// **'Sun: {value}'**
  String chipSunlight(String value);

  /// No description provided for @chipCareLevel.
  ///
  /// In en, this message translates to:
  /// **'Care: {value}'**
  String chipCareLevel(String value);

  /// No description provided for @chipCycle.
  ///
  /// In en, this message translates to:
  /// **'Cycle: {value}'**
  String chipCycle(String value);

  /// No description provided for @logWatering.
  ///
  /// In en, this message translates to:
  /// **'Watering'**
  String get logWatering;

  /// No description provided for @logFertilizing.
  ///
  /// In en, this message translates to:
  /// **'Fertilizing'**
  String get logFertilizing;

  /// No description provided for @logLastWatered.
  ///
  /// In en, this message translates to:
  /// **'Last watered'**
  String get logLastWatered;

  /// No description provided for @logLastFertilized.
  ///
  /// In en, this message translates to:
  /// **'Last fertilized'**
  String get logLastFertilized;

  /// No description provided for @logNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get logNever;

  /// No description provided for @logWaterNow.
  ///
  /// In en, this message translates to:
  /// **'Water now'**
  String get logWaterNow;

  /// No description provided for @logFertilizeNow.
  ///
  /// In en, this message translates to:
  /// **'Fertilize now'**
  String get logFertilizeNow;

  /// No description provided for @logWaterEvery.
  ///
  /// In en, this message translates to:
  /// **'Water every'**
  String get logWaterEvery;

  /// No description provided for @logFertilizeEvery.
  ///
  /// In en, this message translates to:
  /// **'Fertilize every'**
  String get logFertilizeEvery;

  /// No description provided for @logIntervalDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String logIntervalDays(int count);

  /// No description provided for @logNeedsCare.
  ///
  /// In en, this message translates to:
  /// **'Needs care'**
  String get logNeedsCare;

  /// No description provided for @logDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Today} =1{Yesterday} other{{count} days ago}}'**
  String logDaysAgo(int count);

  /// No description provided for @logDueSoon.
  ///
  /// In en, this message translates to:
  /// **'Due soon'**
  String get logDueSoon;

  /// No description provided for @logOverdue.
  ///
  /// In en, this message translates to:
  /// **'Needs water'**
  String get logOverdue;

  /// No description provided for @wateringFrequent.
  ///
  /// In en, this message translates to:
  /// **'Frequent'**
  String get wateringFrequent;

  /// No description provided for @wateringAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get wateringAverage;

  /// No description provided for @wateringMinimum.
  ///
  /// In en, this message translates to:
  /// **'Minimum'**
  String get wateringMinimum;

  /// No description provided for @wateringNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get wateringNone;

  /// No description provided for @sunFullShade.
  ///
  /// In en, this message translates to:
  /// **'Full shade'**
  String get sunFullShade;

  /// No description provided for @sunPartShade.
  ///
  /// In en, this message translates to:
  /// **'Part shade'**
  String get sunPartShade;

  /// No description provided for @sunPartSun.
  ///
  /// In en, this message translates to:
  /// **'Part sun'**
  String get sunPartSun;

  /// No description provided for @sunFullSun.
  ///
  /// In en, this message translates to:
  /// **'Full sun'**
  String get sunFullSun;

  /// No description provided for @careEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get careEasy;

  /// No description provided for @careModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get careModerate;

  /// No description provided for @careHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get careHigh;

  /// No description provided for @cyclePerennial.
  ///
  /// In en, this message translates to:
  /// **'Perennial'**
  String get cyclePerennial;

  /// No description provided for @cycleAnnual.
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get cycleAnnual;

  /// No description provided for @cycleBiennial.
  ///
  /// In en, this message translates to:
  /// **'Biennial'**
  String get cycleBiennial;

  /// No description provided for @cycleBiannual.
  ///
  /// In en, this message translates to:
  /// **'Biannual'**
  String get cycleBiannual;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'No plant found for \"{query}\". Try another name.'**
  String errorNotFound(String query);

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network problem. Check your connection and try again.'**
  String get errorNetwork;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @actionRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get actionRemove;

  /// No description provided for @removeConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove plant?'**
  String get removeConfirmTitle;

  /// No description provided for @removeConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'{name} and its care log will be deleted.'**
  String removeConfirmBody(String name);

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageDutch.
  ///
  /// In en, this message translates to:
  /// **'Nederlands'**
  String get languageDutch;

  /// No description provided for @snackAddedToGarden.
  ///
  /// In en, this message translates to:
  /// **'Added to your garden'**
  String get snackAddedToGarden;

  /// No description provided for @snackWatered.
  ///
  /// In en, this message translates to:
  /// **'Marked as watered'**
  String get snackWatered;

  /// No description provided for @snackFertilized.
  ///
  /// In en, this message translates to:
  /// **'Marked as fertilized'**
  String get snackFertilized;

  /// No description provided for @snackRemoved.
  ///
  /// In en, this message translates to:
  /// **'Plant removed'**
  String get snackRemoved;

  /// No description provided for @notifTestSent.
  ///
  /// In en, this message translates to:
  /// **'Test reminder in 5s'**
  String get notifTestSent;

  /// No description provided for @notifWaterTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to water 🌿'**
  String get notifWaterTitle;

  /// No description provided for @notifWaterBody.
  ///
  /// In en, this message translates to:
  /// **'{name} needs watering today'**
  String notifWaterBody(String name);

  /// No description provided for @notifWaterBodyMany.
  ///
  /// In en, this message translates to:
  /// **'{count} plants need water: {names}'**
  String notifWaterBodyMany(int count, String names);

  /// No description provided for @notifFertTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to fertilize 🌱'**
  String get notifFertTitle;

  /// No description provided for @notifFertBody.
  ///
  /// In en, this message translates to:
  /// **'{name} needs fertilizing today'**
  String notifFertBody(String name);

  /// No description provided for @notifFertBodyMany.
  ///
  /// In en, this message translates to:
  /// **'{count} plants need fertilizing: {names}'**
  String notifFertBodyMany(int count, String names);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'nl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'nl':
      return AppLocalizationsNl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
