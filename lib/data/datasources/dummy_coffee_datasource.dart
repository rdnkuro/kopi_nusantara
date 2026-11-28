import '../../domain/entities/coffee_item.dart';

/// Data dummy (tanpa API/database).
///
/// Gambar dimuat lewat internet; bila gagal dimuat, UI otomatis menampilkan
/// placeholder. Ganti URL dengan `assets/...` jika ingin sepenuhnya offline.
class DummyCoffeeDataSource {
  const DummyCoffeeDataSource();

  static const _u = 'https://images.unsplash.com';
  static const _q = '?auto=format&fit=crop&w=600&q=70';

  List<CoffeeItem> fetchAll() => const [
        CoffeeItem(
          id: 'k1',
          name: 'Kopi Susu Gula Aren',
          description: 'Espresso, susu segar, dan gula aren asli yang gurih manis.',
          price: 22000,
          category: CoffeeCategory.kopi,
          rating: 4.9,
          imageUrl: '$_u/photo-1461023058943-07fcbe16d735$_q',
        ),
        CoffeeItem(
          id: 'k2',
          name: 'Caffe Latte',
          description: 'Espresso lembut berpadu steamed milk dan latte art tipis.',
          price: 28000,
          category: CoffeeCategory.kopi,
          rating: 4.8,
          imageUrl: '$_u/photo-1561882468-9110e03e0f78$_q',
        ),
        CoffeeItem(
          id: 'k3',
          name: 'Cappuccino',
          description: 'Perbandingan seimbang espresso, susu, dan foam yang tebal.',
          price: 28000,
          category: CoffeeCategory.kopi,
          rating: 4.7,
          imageUrl: '$_u/photo-1572442388796-11668a67e53d$_q',
        ),
        CoffeeItem(
          id: 'k4',
          name: 'Americano',
          description: 'Double shot espresso dengan air panas, bersih dan tegas.',
          price: 24000,
          category: CoffeeCategory.kopi,
          rating: 4.5,
          imageUrl: '$_u/photo-1509042239860-f550ce710b93$_q',
        ),
        CoffeeItem(
          id: 'k5',
          name: 'Vietnam Drip',
          description: 'Kopi tetes pelan dengan susu kental manis, pekat dan legit.',
          price: 26000,
          category: CoffeeCategory.kopi,
          rating: 4.6,
          imageUrl: '$_u/photo-1495474472287-4d71bcdd2085$_q',
        ),
        CoffeeItem(
          id: 'k6',
          name: 'Espresso',
          description: 'Single origin Gayo, ekstraksi 25 detik, aroma kuat.',
          price: 18000,
          category: CoffeeCategory.kopi,
          rating: 4.4,
          imageUrl: '$_u/photo-1510707577719-ae7c14805e3a$_q',
        ),
        CoffeeItem(
          id: 'n1',
          name: 'Matcha Latte',
          description: 'Matcha Uji premium dengan susu oat yang creamy.',
          price: 30000,
          category: CoffeeCategory.nonKopi,
          rating: 4.7,
          imageUrl: '$_u/photo-1515823064-d6e0c04616a7$_q',
        ),
        CoffeeItem(
          id: 'n2',
          name: 'Coklat Panas',
          description: 'Dark chocolate Bali dengan marshmallow di atasnya.',
          price: 25000,
          category: CoffeeCategory.nonKopi,
          rating: 4.6,
          imageUrl: '$_u/photo-1542990253-0d0f5be5f0ed$_q',
        ),
        CoffeeItem(
          id: 'n3',
          name: 'Teh Tarik',
          description: 'Teh pekat ditarik hingga berbusa, hangat dan manis pas.',
          price: 20000,
          category: CoffeeCategory.nonKopi,
          rating: 4.3,
          imageUrl: '$_u/photo-1556679343-c7306c1976bc$_q',
        ),
        CoffeeItem(
          id: 'n4',
          name: 'Es Lemon Tea',
          description: 'Teh dingin segar dengan perasan lemon dan sedikit madu.',
          price: 18000,
          category: CoffeeCategory.nonKopi,
          rating: 4.4,
          imageUrl: '$_u/photo-1499638673689-79a0b5115d87$_q',
        ),
        CoffeeItem(
          id: 'm1',
          name: 'Croissant Butter',
          description: 'Renyah di luar, berlapis lembut di dalam, dipanggang pagi.',
          price: 22000,
          category: CoffeeCategory.makanan,
          rating: 4.8,
          imageUrl: '$_u/photo-1555507036-ab1f4038808a$_q',
        ),
        CoffeeItem(
          id: 'm2',
          name: 'Roti Bakar Coklat Keju',
          description: 'Roti tebal bakar dengan coklat leleh dan parutan keju.',
          price: 20000,
          category: CoffeeCategory.makanan,
          rating: 4.5,
          imageUrl: '$_u/photo-1484723091739-30a097e8f929$_q',
        ),
        CoffeeItem(
          id: 'm3',
          name: 'Pisang Goreng Madu',
          description: 'Pisang kepok goreng krispi disiram madu hutan.',
          price: 18000,
          category: CoffeeCategory.makanan,
          rating: 4.2,
          imageUrl: '$_u/photo-1481070555726-e2fe8357725c$_q',
        ),
        CoffeeItem(
          id: 'm4',
          name: 'Nasi Goreng Kampung',
          description: 'Nasi goreng bumbu rempah dengan telur mata sapi dan kerupuk.',
          price: 32000,
          category: CoffeeCategory.makanan,
          rating: 4.7,
          imageUrl: '$_u/photo-1512058564366-18510be2db19$_q',
        ),
      ];
}
