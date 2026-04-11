import 'package:flutter/material.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.backgroundColor = const Color(0xFFF3F3F3),
    this.fallbackAsset,
    this.fallbackIcon = Icons.broken_image_outlined,
    this.fallbackIconSize = 36,
    this.fallbackIconColor = Colors.grey,
  });

  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Color backgroundColor;
  final String? fallbackAsset;
  final IconData fallbackIcon;
  final double fallbackIconSize;
  final Color fallbackIconColor;

  bool get _hasValidImageUrl {
    final value = imageUrl?.trim();
    return value != null && value.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    Widget child;

    if (_hasValidImageUrl) {
      child = Image.network(
        imageUrl!.trim(),
        width: width,
        height: height,
        fit: fit,
        webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
        loadingBuilder: (context, image, loadingProgress) {
          if (loadingProgress == null) {
            return image;
          }

          return _buildFallback();
        },
        errorBuilder: (context, error, stackTrace) => _buildFallback(),
      );
    } else {
      child = _buildFallback();
    }

    if (borderRadius != null) {
      child = ClipRRect(borderRadius: borderRadius!, child: child);
    }

    return SizedBox(width: width, height: height, child: child);
  }

  Widget _buildFallback() {
    return Container(
      width: width,
      height: height,
      color: backgroundColor,
      alignment: Alignment.center,
      child: fallbackAsset != null
          ? Padding(
              padding: const EdgeInsets.all(12),
              child: Image.asset(fallbackAsset!, fit: BoxFit.contain),
            )
          : Icon(
              fallbackIcon,
              size: fallbackIconSize,
              color: fallbackIconColor,
            ),
    );
  }
}
