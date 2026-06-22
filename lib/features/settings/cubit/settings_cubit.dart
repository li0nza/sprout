import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_ce/hive.dart';

/// Holds the user's chosen [Locale]. `null` means "follow the system locale".
/// Persisted in a Hive settings box so the choice survives restarts.
class SettingsCubit extends Cubit<Locale?> {
  SettingsCubit(this._box) : super(_read(_box));

  static const _key = 'locale';

  final Box _box;

  static Locale? _read(Box box) {
    final code = box.get(_key) as String?;
    return code == null ? null : Locale(code);
  }

  Future<void> setLocale(Locale? locale) async {
    if (locale == null) {
      await _box.delete(_key);
    } else {
      await _box.put(_key, locale.languageCode);
    }
    emit(locale);
  }
}
