import '../entities/coffee_item.dart';
import '../repositories/coffee_repository.dart';

/// Use case: mengambil seluruh daftar menu.
class GetCoffeeMenu {
  const GetCoffeeMenu(this._repository);

  final CoffeeRepository _repository;

  List<CoffeeItem> call() => _repository.getMenu();
}
