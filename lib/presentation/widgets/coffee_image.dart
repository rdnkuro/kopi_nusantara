import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/entities/coffee_item.dart';

/// Image.network dengan loading indicator dan fallback bila gambar gagal dimuat
/// (misalnya saat offline), sehingga tampilan kartu tetap rapi.
class CoffeeImage extends StatelessWidget {
  const CoffeeImage({super.key, required this.item});

  final CoffeeItem item;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      item.imageUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return const _Placeholder(child: CircularProgressIndicator(strokeWidth: 2));
      },
      errorBuilder: (context, error, stack) => _Placeholder(
        child: Icon(item.category.icon, size: 44, color: AppColors.mocha),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.latte, AppColors.cream],
        ),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}
