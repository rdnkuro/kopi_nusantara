import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../providers/menu_provider.dart';
import '../widgets/category_chips.dart';
import '../widgets/home_header.dart';
import '../widgets/menu_grid.dart';
import '../widgets/promo_banner.dart';
import '../widgets/search_field.dart';

/// Satu-satunya halaman aplikasi (single screen).
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: const [
            HomeHeader(),
            SizedBox(height: 20),
            PromoBanner(),
            SizedBox(height: 20),
            SearchField(),
            SizedBox(height: 16),
            CategoryChips(),
            SizedBox(height: 24),
            _MenuSectionHeader(),
            SizedBox(height: 12),
            MenuGrid(),
          ],
        ),
      ),
    );
  }
}

/// Judul seksi + tombol filter favorit (komponen interaktif #3).
class _MenuSectionHeader extends StatelessWidget {
  const _MenuSectionHeader();

  @override
  Widget build(BuildContext context) {
    final onlyFavorites =
        context.select<MenuProvider, bool>((p) => p.onlyFavorites);
    final favoriteCount =
        context.select<MenuProvider, int>((p) => p.favoriteCount);

    return Row(
      children: [
        Expanded(
          child: Text(
            onlyFavorites ? 'Menu Favoritmu' : 'Menu Pilihan',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 18,
                ),
          ),
        ),
        GestureDetector(
          onTap: context.read<MenuProvider>().toggleOnlyFavorites,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: onlyFavorites ? Colors.redAccent : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: onlyFavorites ? Colors.redAccent : AppColors.latte,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  onlyFavorites
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  size: 16,
                  color: onlyFavorites ? Colors.white : Colors.redAccent,
                ),
                const SizedBox(width: 6),
                Text(
                  'Favorit ($favoriteCount)',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: onlyFavorites ? Colors.white : AppColors.espresso,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
