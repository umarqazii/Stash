import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// Displays a wishlist item image from either a local file path or a cached
/// network URL, falling back to a placeholder icon when neither is set.
class ItemImage extends StatelessWidget {
  final String? imageUrl;
  final String? imagePath;
  final double size;
  final double borderRadius;

  const ItemImage({
    super.key,
    this.imageUrl,
    this.imagePath,
    this.size = 72,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    final trimmedPath = imagePath?.trim();
    final trimmedUrl = imageUrl?.trim();
    final cacheSize = (size * 3).round();

    if (trimmedPath != null && trimmedPath.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Image.file(
          File(trimmedPath),
          width: size,
          height: size,
          fit: BoxFit.cover,
          cacheWidth: cacheSize,
          errorBuilder: (context, error, stackTrace) =>
              _imageBox(context, Icons.broken_image_outlined),
        ),
      );
    }

    if (trimmedUrl != null && trimmedUrl.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: CachedNetworkImage(
          imageUrl: trimmedUrl,
          width: size,
          height: size,
          fit: BoxFit.cover,
          memCacheWidth: cacheSize,
          placeholder: (context, url) =>
              _imageBox(context, Icons.shopping_bag_outlined, loading: true),
          errorWidget: (context, url, error) =>
              _imageBox(context, Icons.broken_image_outlined),
        ),
      );
    }

    return _imageBox(context, Icons.shopping_bag_outlined);
  }

  Widget _imageBox(
    BuildContext context,
    IconData icon, {
    bool loading = false,
  }) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: loading
          ? const Center(
              child: SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          : Icon(icon, size: size * 0.44, color: colors.onPrimaryContainer),
    );
  }
}
