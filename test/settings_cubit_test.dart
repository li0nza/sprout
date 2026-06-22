import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:plant/features/settings/cubit/settings_cubit.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory dir;
  late Box box;

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('settings_test');
    Hive.init(dir.path);
    box = await Hive.openBox('settings');
  });

  tearDown(() async {
    await Hive.deleteFromDisk();
    dir.deleteSync(recursive: true);
  });

  test('defaults to system locale (null)', () {
    final cubit = SettingsCubit(box);
    expect(cubit.state, isNull);
  });

  test('setLocale persists and emits', () async {
    final cubit = SettingsCubit(box);
    await cubit.setLocale(const Locale('nl'));
    expect(cubit.state, const Locale('nl'));
    expect(box.get('locale'), 'nl');

    // A fresh cubit reads the persisted value.
    expect(SettingsCubit(box).state, const Locale('nl'));
  });

  test('setLocale(null) clears the override', () async {
    final cubit = SettingsCubit(box);
    await cubit.setLocale(const Locale('en'));
    await cubit.setLocale(null);
    expect(cubit.state, isNull);
    expect(box.containsKey('locale'), isFalse);
  });
}
