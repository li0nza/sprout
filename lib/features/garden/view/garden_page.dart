import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant/core/care/watering_schedule.dart';
import 'package:plant/core/di/locator.dart';
import 'package:plant/core/theme/app_theme.dart';
import 'package:plant/data/notification_service.dart';
import 'package:plant/data/models/saved_plant.dart';
import 'package:plant/features/detail/view/detail_page.dart';
import 'package:plant/features/garden/cubit/garden_cubit.dart';
import 'package:plant/features/scan/view/scan_page.dart';
import 'package:plant/features/settings/cubit/settings_cubit.dart';
import 'package:plant/l10n/app_localizations.dart';
import 'package:plant/widgets/leaf_illustration.dart';
import 'package:plant/widgets/plant_image.dart';

class GardenPage extends StatelessWidget {
  const GardenPage({super.key});

  void _openScan(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const ScanPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    // Keep reminder copy in sync with the active locale.
    getIt<NotificationService>().setCopy(NotificationCopy(
      waterTitle: l10n.notifWaterTitle,
      fertTitle: l10n.notifFertTitle,
      waterBody: (names) => names.length == 1
          ? l10n.notifWaterBody(names.first)
          : l10n.notifWaterBodyMany(names.length, names.join(', ')),
      fertBody: (names) => names.length == 1
          ? l10n.notifFertBody(names.first)
          : l10n.notifFertBodyMany(names.length, names.join(', ')),
    ));

    return Scaffold(
      floatingActionButton: BlocBuilder<GardenCubit, List<SavedPlant>>(
        builder: (context, plants) {
          if (plants.isEmpty) return const SizedBox.shrink();
          return FloatingActionButton.extended(
            onPressed: () => _openScan(context),
            icon: const Icon(Icons.qr_code_scanner_rounded),
            label: Text(l10n.scanTitle),
          ).animate().scale(
                duration: 320.ms,
                curve: Curves.easeOutBack,
              );
        },
      ),
      body: BlocBuilder<GardenCubit, List<SavedPlant>>(
        builder: (context, plants) {
          return CustomScrollView(
            slivers: [
              SliverAppBar.large(
                pinned: true,
                title: Text(l10n.gardenTitle),
                actions: const [
                  _TestNotificationButton(),
                  _LanguageButton(),
                  SizedBox(width: 8),
                ],
              ),
              if (plants.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _EmptyGarden(onScan: () => _openScan(context)),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 120),
                  sliver: SliverList.separated(
                    itemCount: plants.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final plant = plants[index];
                      return _PlantCard(plant: plant)
                          .animate()
                          .fadeIn(delay: (index * 70).ms, duration: 360.ms)
                          .slideY(begin: 0.12, curve: Curves.easeOut);
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _TestNotificationButton extends StatelessWidget {
  const _TestNotificationButton();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return IconButton(
      icon: const Icon(Icons.notifications_active_rounded),
      tooltip: l10n.notifTestSent,
      onPressed: () {
        getIt<NotificationService>().showTest(
          l10n.notifWaterTitle,
          l10n.notifWaterBody('Sprout'),
        );
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.notifTestSent)));
      },
    );
  }
}

class _LanguageButton extends StatelessWidget {
  const _LanguageButton();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PopupMenuButton<String>(
      icon: const Icon(Icons.translate_rounded),
      tooltip: l10n.language,
      onSelected: (value) {
        final cubit = context.read<SettingsCubit>();
        cubit.setLocale(value == 'system' ? null : Locale(value));
      },
      itemBuilder: (context) => [
        PopupMenuItem(value: 'system', child: Text(l10n.languageSystem)),
        PopupMenuItem(value: 'en', child: Text(l10n.languageEnglish)),
        PopupMenuItem(value: 'nl', child: Text(l10n.languageDutch)),
      ],
    );
  }
}

class _EmptyGarden extends StatelessWidget {
  const _EmptyGarden({required this.onScan});

  final VoidCallback onScan;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const LeafIllustration(size: 180),
          const SizedBox(height: 36),
          Text(
            l10n.gardenEmptyTitle,
            style: text.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.gardenEmptyBody,
            style: text.bodyMedium?.copyWith(color: AppTheme.softText),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: onScan,
            icon: const Icon(Icons.qr_code_scanner_rounded),
            label: Text(l10n.gardenScanFirst),
          ),
        ],
      ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.08),
    );
  }
}

class _PlantCard extends StatelessWidget {
  const _PlantCard({required this.plant});

  final SavedPlant plant;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);

    final waterStatus = WateringSchedule.status(
      intervalDays: plant.wateringIntervalDays,
      last: plant.lastWatered,
    );
    final fertStatus = WateringSchedule.status(
      intervalDays: plant.fertilizingIntervalDays,
      last: plant.lastFertilized,
    );
    final needsCare = _isDue(waterStatus) || _isDue(fertStatus);

    return Card(
      shape: needsCare
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: const BorderSide(color: AppTheme.accentOrange, width: 1.5),
            )
          : null,
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => DetailPage(plant: plant.toPlant()),
            ),
          );
        },
        onLongPress: () => _confirmRemove(context, plant),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Hero(
                tag: 'plant-${plant.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: PlantImage(
                    url: plant.imageUrl,
                    width: 84,
                    height: 84,
                    iconSize: 48,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            plant.commonName,
                            style: text.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (needsCare) _NeedsCareChip(label: l10n.logNeedsCare),
                      ],
                    ),
                    if (plant.scientificName.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        plant.scientificName,
                        style: text.bodySmall?.copyWith(
                          color: AppTheme.softText,
                          fontStyle: FontStyle.italic,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const SizedBox(height: 10),
                    _CareBadge(
                      icon: Icons.water_drop_rounded,
                      status: waterStatus,
                      last: plant.lastWatered,
                    ),
                    const SizedBox(height: 4),
                    _CareBadge(
                      icon: Icons.grass_rounded,
                      status: fertStatus,
                      last: plant.lastFertilized,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppTheme.softText),
            ],
          ),
        ),
      ),
    );
  }
}

bool _isDue(WateringStatus s) =>
    s == WateringStatus.overdue || s == WateringStatus.dueSoon;

class _NeedsCareChip extends StatelessWidget {
  const _NeedsCareChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppTheme.accentOrange.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppTheme.accentOrange,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

Future<void> _confirmRemove(BuildContext context, SavedPlant plant) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final cubit = context.read<GardenCubit>();

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.removeConfirmTitle),
      content: Text(l10n.removeConfirmBody(plant.commonName)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(l10n.actionCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(l10n.actionRemove),
        ),
      ],
    ),
  );

  if (confirmed ?? false) {
    await cubit.remove(plant.id);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.snackRemoved)));
  }
}

/// Compact care indicator: icon + relative date of the last action. Coloured
/// orange when that care is due/overdue, green when recent, muted when never.
class _CareBadge extends StatelessWidget {
  const _CareBadge({
    required this.icon,
    required this.status,
    required this.last,
  });

  final IconData icon;
  final WateringStatus status;
  final DateTime? last;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final color = switch (status) {
      WateringStatus.overdue || WateringStatus.dueSoon => AppTheme.accentOrange,
      WateringStatus.ok => AppTheme.primaryGreen,
      WateringStatus.unknown => AppTheme.softText,
    };
    final label = last == null
        ? l10n.logNever
        : l10n.logDaysAgo(WateringSchedule.daysSince(last!));

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 6),
        Text(
          label,
          style: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(color: color, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
