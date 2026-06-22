import 'package:plant/l10n/app_localizations.dart';

/// Maps raw care enum strings (watering/sunlight/…) to localized, human-friendly
/// labels. Unknown values fall back to a prettified version of the raw string.
class CareLabels {
  const CareLabels._();

  static String watering(AppLocalizations l10n, String? raw) {
    switch (raw?.toLowerCase()) {
      case 'frequent':
        return l10n.wateringFrequent;
      case 'average':
        return l10n.wateringAverage;
      case 'minimum':
        return l10n.wateringMinimum;
      case 'none':
        return l10n.wateringNone;
      default:
        return _pretty(raw);
    }
  }

  static String sunlight(AppLocalizations l10n, String raw) {
    switch (raw.toLowerCase().replaceAll(' ', '_')) {
      case 'full_shade':
        return l10n.sunFullShade;
      case 'part_shade':
      case 'partial_shade':
        return l10n.sunPartShade;
      case 'sun-part_shade':
      case 'part_sun':
      case 'part_sun-part_shade':
        return l10n.sunPartSun;
      case 'full_sun':
        return l10n.sunFullSun;
      default:
        return _pretty(raw);
    }
  }

  static String careLevel(AppLocalizations l10n, String? raw) {
    switch (raw?.toLowerCase()) {
      case 'easy':
      case 'low':
        return l10n.careEasy;
      case 'medium':
      case 'moderate':
        return l10n.careModerate;
      case 'high':
      case 'difficult':
        return l10n.careHigh;
      default:
        return _pretty(raw);
    }
  }

  static String cycle(AppLocalizations l10n, String? raw) {
    switch (raw?.toLowerCase()) {
      case 'perennial':
        return l10n.cyclePerennial;
      case 'annual':
        return l10n.cycleAnnual;
      case 'biennial':
        return l10n.cycleBiennial;
      case 'biannual':
        return l10n.cycleBiannual;
      default:
        return _pretty(raw);
    }
  }

  static String _pretty(String? raw) {
    if (raw == null || raw.trim().isEmpty) return '—';
    final words = raw.replaceAll(RegExp(r'[_-]'), ' ').trim().split(' ');
    return words
        .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }
}
