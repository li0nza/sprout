import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:plant/core/theme/app_theme.dart';
import 'package:plant/widgets/leaf_illustration.dart';
import 'package:shimmer/shimmer.dart';

/// Network plant photo with a shimmer placeholder and a graceful illustrated
/// fallback when there is no image or it fails to load.
class PlantImage extends StatelessWidget {
  const PlantImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.iconSize = 120,
  });

  final String? url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final fallback = _Fallback(width: width, height: height, iconSize: iconSize);
    if (url == null) return fallback;

    return CachedNetworkImage(
      imageUrl: url!,
      width: width,
      height: height,
      fit: fit,
      placeholder: (_, _) => Shimmer.fromColors(
        baseColor: AppTheme.surfaceHigh,
        highlightColor: AppTheme.surface,
        child: Container(width: width, height: height, color: AppTheme.surfaceHigh),
      ),
      errorWidget: (_, _, _) => fallback,
    );
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback({this.width, this.height, required this.iconSize});

  final double? width;
  final double? height;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.surfaceHigh, AppTheme.surface],
        ),
      ),
      alignment: Alignment.center,
      child: LeafIllustration(size: iconSize, animate: false),
    );
  }
}
