import 'package:flutter_test/flutter_test.dart';
import 'package:kopi_nusantara/core/utils/formatter.dart';
import 'package:kopi_nusantara/data/datasources/dummy_coffee_datasource.dart';
import 'package:kopi_nusantara/data/repositories/coffee_repository_impl.dart';
import 'package:kopi_nusantara/domain/entities/coffee_item.dart';
import 'package:kopi_nusantara/domain/usecases/get_coffee_menu.dart';
import 'package:kopi_nusantara/presentation/providers/menu_provider.dart';

MenuProvider _buildProvider() => MenuProvider(
      const GetCoffeeMenu(CoffeeRepositoryImpl(DummyCoffeeDataSource())),
    );

void main() {
  test('pencarian menyaring menu berdasarkan nama', () {
    final provider = _buildProvider()..setQuery('latte');

    expect(provider.items, isNotEmpty);
    expect(
      provider.items.every(
        (e) =>
            e.name.toLowerCase().contains('latte') ||
            e.description.toLowerCase().contains('latte'),
      ),
      isTrue,
    );
  });

  test('filter kategori hanya menampilkan kategori terpilih', () {
    final provider = _buildProvider()..setCategory(CoffeeCategory.makanan);

    expect(provider.items, isNotEmpty);
    expect(
      provider.items.every((e) => e.category == CoffeeCategory.makanan),
      isTrue,
    );
  });

  test('favorit dapat di-toggle dan difilter', () {
    final provider = _buildProvider();
    final id = provider.items.first.id;

    provider.toggleFavorite(id);
    expect(provider.isFavorite(id), isTrue);

    provider.toggleOnlyFavorites();
    expect(provider.items.map((e) => e.id), [id]);

    provider.toggleFavorite(id);
    expect(provider.items, isEmpty);
  });

  test('formatRupiah memakai pemisah ribuan titik', () {
    expect(formatRupiah(500), 'Rp 500');
    expect(formatRupiah(28000), 'Rp 28.000');
    expect(formatRupiah(1250000), 'Rp 1.250.000');
  });
}
