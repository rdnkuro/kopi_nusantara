import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'data/datasources/dummy_coffee_datasource.dart';
import 'data/repositories/coffee_repository_impl.dart';
import 'domain/usecases/get_coffee_menu.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/providers/menu_provider.dart';

void main() {
  runApp(const KopiNusantaraApp());
}

class KopiNusantaraApp extends StatelessWidget {
  const KopiNusantaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // Dependency wiring: datasource -> repository -> usecase -> provider.
      create: (_) => MenuProvider(
        const GetCoffeeMenu(
          CoffeeRepositoryImpl(DummyCoffeeDataSource()),
        ),
      ),
      child: MaterialApp(
        title: 'Kopi Nusantara',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const HomePage(),
      ),
    );
  }
}
