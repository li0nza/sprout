import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:plant/core/di/locator.dart';
import 'package:plant/core/theme/app_theme.dart';
import 'package:plant/data/models/plant.dart';
import 'package:plant/data/plant_api.dart';
import 'package:plant/features/detail/view/detail_page.dart';
import 'package:plant/features/scan/cubit/scan_cubit.dart';
import 'package:plant/l10n/app_localizations.dart';
import 'package:plant/widgets/leaf_illustration.dart';

class ScanPage extends StatelessWidget {
  const ScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ScanCubit>(
      create: (_) => getIt<ScanCubit>(),
      child: const _ScanView(),
    );
  }
}

class _ScanView extends StatefulWidget {
  const _ScanView();

  @override
  State<_ScanView> createState() => _ScanViewState();
}

class _ScanViewState extends State<_ScanView> {
  final MobileScannerController _scanner = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  final TextEditingController _manual = TextEditingController();

  @override
  void dispose() {
    _scanner.dispose();
    _manual.dispose();
    super.dispose();
  }

  // Replace the scanner with the detail page so the camera stops and can't
  // re-detect the same code behind the new route.
  void _openDetail(BuildContext context, Plant plant) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => DetailPage(plant: plant)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.scanTitle),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      body: BlocConsumer<ScanCubit, ScanState>(
        listener: (context, state) {
          switch (state) {
            case ScanLoaded(:final plant):
              _openDetail(context, plant);
            case ScanError(:final error, :final query):
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(content: Text(_errorText(l10n, error, query))),
                );
              context.read<ScanCubit>().reset();
            default:
              break;
          }
        },
        builder: (context, state) {
          final loading = state is ScanLoading;
          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _ScannerFrame(controller: _scanner),
                    const SizedBox(height: 16),
                    Text(
                      l10n.scanHint,
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(color: AppTheme.softText),
                    ),
                    const SizedBox(height: 28),
                    _DividerLabel(label: l10n.scanManualLabel),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _manual,
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        hintText: l10n.scanManualPlaceholder,
                        prefixIcon: const Icon(Icons.search_rounded),
                      ),
                      onSubmitted: (v) => context.read<ScanCubit>().lookup(
                            v,
                            lang: Localizations.localeOf(context).languageCode,
                          ),
                    ),
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      onPressed: loading
                          ? null
                          : () => context.read<ScanCubit>().lookup(
                                _manual.text,
                                lang:
                                    Localizations.localeOf(context).languageCode,
                              ),
                      icon: const Icon(Icons.eco_rounded),
                      label: Text(l10n.scanLookup),
                    ),
                  ],
                ),
              ),
              if (loading) _LoadingOverlay(message: l10n.scanSearching),
            ],
          );
        },
      ),
    );
  }
}

class _ScannerFrame extends StatelessWidget {
  const _ScannerFrame({required this.controller});

  final MobileScannerController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AspectRatio(
      aspectRatio: 1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          fit: StackFit.expand,
          children: [
            MobileScanner(
              controller: controller,
              onDetect: (capture) {
                final raw = capture.barcodes.isNotEmpty
                    ? capture.barcodes.first.rawValue
                    : null;
                if (raw != null && raw.trim().isNotEmpty) {
                  context.read<ScanCubit>().onDetect(
                        raw.trim(),
                        lang: Localizations.localeOf(context).languageCode,
                      );
                }
              },
              errorBuilder: (context, error) => _ScannerError(
                message: error.errorCode.message,
                hint: l10n.scanManualLabel,
              ),
            ),
            // Corner frame + animated scan line.
            IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: AppTheme.primaryGreen.withValues(alpha: 0.6),
                    width: 2,
                  ),
                ),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    height: 2,
                    margin: const EdgeInsets.symmetric(horizontal: 24),
                    color: AppTheme.accentOrange,
                  )
                      .animate(onPlay: (c) => c.repeat(reverse: true))
                      .moveY(
                        begin: 30,
                        end: 300,
                        duration: 2200.ms,
                        curve: Curves.easeInOut,
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScannerError extends StatelessWidget {
  const _ScannerError({required this.message, required this.hint});

  final String message;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.surface,
      padding: const EdgeInsets.all(24),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.no_photography_rounded,
              size: 48, color: AppTheme.softText),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppTheme.softText),
          ),
          const SizedBox(height: 8),
          Text(
            hint,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.primaryGreen,
                ),
          ),
        ],
      ),
    );
  }
}

class _DividerLabel extends StatelessWidget {
  const _DividerLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(color: AppTheme.softText),
          ),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}

class _LoadingOverlay extends StatelessWidget {
  const _LoadingOverlay({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ColoredBox(
        color: AppTheme.background.withValues(alpha: 0.82),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const LeafIllustration(size: 120),
            const SizedBox(height: 24),
            Text(message, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            const SizedBox(
              width: 26,
              height: 26,
              child: CircularProgressIndicator(strokeWidth: 2.4),
            ),
          ],
        ),
      ).animate().fadeIn(duration: 200.ms),
    );
  }
}

String _errorText(AppLocalizations l10n, PlantApiError error, String query) {
  switch (error) {
    case PlantApiError.notFound:
      return l10n.errorNotFound(query);
    case PlantApiError.network:
      return l10n.errorNetwork;
    case PlantApiError.unknown:
      return l10n.errorGeneric;
  }
}
