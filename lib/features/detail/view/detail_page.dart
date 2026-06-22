import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant/core/care/pet_toxicity.dart';
import 'package:plant/core/di/locator.dart';
import 'package:plant/core/localization/care_labels.dart';
import 'package:plant/core/theme/app_theme.dart';
import 'package:plant/data/garden_store.dart';
import 'package:plant/data/models/plant.dart';
import 'package:plant/features/detail/cubit/detail_cubit.dart';
import 'package:plant/l10n/app_localizations.dart';
import 'package:plant/widgets/care_chip.dart';
import 'package:plant/widgets/plant_image.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.plant});

  final Plant plant;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DetailCubit>(
      create: (_) => DetailCubit(getIt<GardenStore>(), plant: plant),
      child: const _DetailView(),
    );
  }
}

class _DetailView extends StatelessWidget {
  const _DetailView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;

    return BlocBuilder<DetailCubit, DetailState>(
      builder: (context, state) {
        final plant = state.plant;
        var i = 0;
        Widget reveal(Widget child) => child
            .animate()
            .fadeIn(delay: (60 * i++).ms, duration: 340.ms)
            .slideY(begin: 0.1, curve: Curves.easeOut);

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              _Header(plant: plant),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
                sliver: SliverList.list(
                  children: [
                    reveal(Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(plant.commonName, style: text.headlineSmall),
                        if (plant.scientificName.isNotEmpty &&
                            plant.scientificName.toLowerCase() !=
                                plant.commonName.toLowerCase()) ...[
                          const SizedBox(height: 4),
                          Text(
                            plant.scientificName,
                            style: text.titleMedium?.copyWith(
                              fontStyle: FontStyle.italic,
                              color: AppTheme.softText,
                            ),
                          ),
                        ],
                      ],
                    )),
                    if (plant.otherNames.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      reveal(Text(
                        l10n.detailAlsoKnownAs(plant.otherNames.join(', ')),
                        style: text.bodySmall
                            ?.copyWith(color: AppTheme.softText),
                      )),
                    ],
                    const SizedBox(height: 18),
                    reveal(_CareChips(plant: plant)),
                    if (classifyPetToxicity(plant.careSections['toxicity'])
                        case final tox when tox != PetToxicity.unknown) ...[
                      const SizedBox(height: 16),
                      reveal(_PetToxicityBanner(toxicity: tox)),
                    ],
                    if (plant.description != null) ...[
                      const SizedBox(height: 24),
                      reveal(_Section(
                        title: l10n.detailDescription,
                        body: plant.description!,
                      )),
                    ],
                    ..._careSections(context, plant, reveal),
                    const SizedBox(height: 28),
                    reveal(const _CareLogCard()),
                    if (!state.isSaved) ...[
                      const SizedBox(height: 20),
                      reveal(FilledButton.icon(
                        onPressed: () {
                          context.read<DetailCubit>().addToGarden();
                          _snack(context, l10n.snackAddedToGarden);
                        },
                        icon: const Icon(Icons.add_rounded),
                        label: Text(l10n.detailAddToGarden),
                      )),
                    ],
                    const SizedBox(height: 28),
                    const _SourcesCaption(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _careSections(
    BuildContext context,
    Plant plant,
    Widget Function(Widget) reveal,
  ) {
    final l10n = AppLocalizations.of(context);
    final order = {
      'care': l10n.detailCare,
      'watering': l10n.detailWateringSection,
      'sunlight': l10n.detailSunlightSection,
      'pruning': l10n.detailPruningSection,
      'toxicity': l10n.detailToxicitySection,
    };
    final widgets = <Widget>[];
    for (final entry in order.entries) {
      final body = plant.careSections[entry.key];
      if (body == null || body.isEmpty) continue;
      widgets
        ..add(const SizedBox(height: 24))
        ..add(reveal(_Section(title: entry.value, body: body)));
    }
    return widgets;
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.plant});

  final Plant plant;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 320,
      pinned: true,
      stretch: true,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsetsDirectional.only(
          start: 20,
          bottom: 16,
          end: 20,
        ),
        title: Text(
          plant.commonName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: 'plant-${plant.id}',
              child: PlantImage(url: plant.imageUrl, iconSize: 140),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, AppTheme.background],
                  stops: [0.45, 1],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CareChips extends StatelessWidget {
  const _CareChips({required this.plant});

  final Plant plant;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final chips = <Widget>[
      if (plant.watering != null)
        CareChip(
          icon: Icons.water_drop_rounded,
          label: CareLabels.watering(l10n, plant.watering),
        ),
      for (final sun in plant.sunlight)
        CareChip(
          icon: Icons.wb_sunny_rounded,
          label: CareLabels.sunlight(l10n, sun),
        ),
      if (plant.careLevel != null)
        CareChip(
          icon: Icons.spa_rounded,
          label: CareLabels.careLevel(l10n, plant.careLevel),
        ),
      if (plant.cycle != null)
        CareChip(
          icon: Icons.autorenew_rounded,
          label: CareLabels.cycle(l10n, plant.cycle),
        ),
    ];
    if (chips.isEmpty) return const SizedBox.shrink();
    return Wrap(spacing: 10, runSpacing: 10, children: chips);
  }
}

class _PetToxicityBanner extends StatelessWidget {
  const _PetToxicityBanner({required this.toxicity});

  final PetToxicity toxicity;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final toxic = toxicity == PetToxicity.toxic;
    final color = toxic ? AppTheme.accentOrange : AppTheme.primaryGreen;
    final icon = toxic ? Icons.warning_amber_rounded : Icons.pets_rounded;
    final label = toxic ? l10n.detailToxicWarning : l10n.detailPetSafe;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: text.titleLarge),
        const SizedBox(height: 8),
        Text(
          body,
          style: text.bodyMedium?.copyWith(
            color: const Color(0xFFD2DDD5),
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _CareLogCard extends StatelessWidget {
  const _CareLogCard();

  Future<void> _pick(
    BuildContext context,
    DateTime? current,
    ValueChanged<DateTime> onPicked,
  ) async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: current ?? now,
      firstDate: DateTime(now.year - 5),
      lastDate: now,
    );
    if (date != null) onPicked(date);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<DetailCubit>();
    final state = context.watch<DetailCubit>().state;
    final saved = state.saved;

    return Card(
      color: AppTheme.surfaceHigh,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            _LogRow(
              icon: Icons.water_drop_rounded,
              label: l10n.logLastWatered,
              date: saved?.lastWatered,
              actionLabel: l10n.logWaterNow,
              onPickDate: () => _pick(
                context,
                saved?.lastWatered,
                (d) {
                  cubit.markWatered(d);
                  _snack(context, l10n.snackWatered);
                },
              ),
              onNow: () {
                cubit.markWatered(DateTime.now());
                _snack(context, l10n.snackWatered);
              },
            ),
            const Divider(height: 28),
            _LogRow(
              icon: Icons.grass_rounded,
              label: l10n.logLastFertilized,
              date: saved?.lastFertilized,
              actionLabel: l10n.logFertilizeNow,
              onPickDate: () => _pick(
                context,
                saved?.lastFertilized,
                (d) {
                  cubit.markFertilized(d);
                  _snack(context, l10n.snackFertilized);
                },
              ),
              onNow: () {
                cubit.markFertilized(DateTime.now());
                _snack(context, l10n.snackFertilized);
              },
            ),
            const Divider(height: 28),
            _IntervalRow(
              icon: Icons.water_drop_outlined,
              label: l10n.logWaterEvery,
              days: saved?.wateringIntervalDays ?? 7,
              onChanged: cubit.setWateringInterval,
            ),
            const SizedBox(height: 14),
            _IntervalRow(
              icon: Icons.grass_outlined,
              label: l10n.logFertilizeEvery,
              days: saved?.fertilizingIntervalDays ?? 14,
              onChanged: cubit.setFertilizingInterval,
            ),
          ],
        ),
      ),
    );
  }
}

class _IntervalRow extends StatelessWidget {
  const _IntervalRow({
    required this.icon,
    required this.label,
    required this.days,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final int days;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(icon, color: AppTheme.primaryGreen),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: text.labelMedium?.copyWith(color: AppTheme.softText)),
              const SizedBox(height: 2),
              Text(l10n.logIntervalDays(days), style: text.titleMedium),
            ],
          ),
        ),
        IconButton(
          onPressed: days > 1 ? () => onChanged(days - 1) : null,
          icon: const Icon(Icons.remove_circle_outline_rounded),
          color: AppTheme.primaryGreen,
        ),
        IconButton(
          onPressed: days < 60 ? () => onChanged(days + 1) : null,
          icon: const Icon(Icons.add_circle_outline_rounded),
          color: AppTheme.primaryGreen,
        ),
      ],
    );
  }
}

class _LogRow extends StatelessWidget {
  const _LogRow({
    required this.icon,
    required this.label,
    required this.date,
    required this.actionLabel,
    required this.onPickDate,
    required this.onNow,
  });

  final IconData icon;
  final String label;
  final DateTime? date;
  final String actionLabel;
  final VoidCallback onPickDate;
  final VoidCallback onNow;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final value = date == null
        ? l10n.logNever
        : MaterialLocalizations.of(context).formatMediumDate(date!);

    return Row(
      children: [
        Icon(icon, color: AppTheme.primaryGreen),
        const SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: onPickDate,
            behavior: HitTestBehavior.opaque,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: text.labelMedium
                        ?.copyWith(color: AppTheme.softText)),
                const SizedBox(height: 2),
                Text(value, style: text.titleMedium),
              ],
            ),
          ),
        ),
        FilledButton.tonal(
          onPressed: onNow,
          style: FilledButton.styleFrom(
            backgroundColor: AppTheme.primaryGreen.withValues(alpha: 0.18),
            foregroundColor: AppTheme.primaryGreen,
            minimumSize: const Size(0, 40),
            padding: const EdgeInsets.symmetric(horizontal: 16),
          ),
          child: Text(actionLabel),
        ),
      ],
    );
  }
}

class _SourcesCaption extends StatelessWidget {
  const _SourcesCaption();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Text(
        '${l10n.detailSourcesLabel}: Wikipedia · GBIF · CC BY-SA',
        style: Theme.of(context)
            .textTheme
            .labelSmall
            ?.copyWith(color: AppTheme.softText),
      ),
    );
  }
}

void _snack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
