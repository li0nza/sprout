import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant/core/di/locator.dart';
import 'package:plant/core/theme/app_theme.dart';
import 'package:plant/features/garden/cubit/garden_cubit.dart';
import 'package:plant/features/garden/view/garden_page.dart';
import 'package:plant/features/settings/cubit/settings_cubit.dart';
import 'package:plant/l10n/app_localizations.dart';

class PlantApp extends StatelessWidget {
  const PlantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SettingsCubit>.value(value: getIt<SettingsCubit>()),
        BlocProvider<GardenCubit>(create: (_) => getIt<GardenCubit>()),
      ],
      child: BlocBuilder<SettingsCubit, Locale?>(
        builder: (context, locale) {
          return MaterialApp(
            onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.dark,
            locale: locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const GardenPage(),
          );
        },
      ),
    );
  }
}
