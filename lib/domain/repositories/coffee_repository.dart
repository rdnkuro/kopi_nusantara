import '../entities/coffee_item.dart';

/// Kontrak sumber data menu. Implementasinya ada di layer data.
abstract class CoffeeRepository {
  List<CoffeeItem> getMenu();
}
