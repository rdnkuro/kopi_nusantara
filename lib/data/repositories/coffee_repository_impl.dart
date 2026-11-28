import '../../domain/entities/coffee_item.dart';
import '../../domain/repositories/coffee_repository.dart';
import '../datasources/dummy_coffee_datasource.dart';

class CoffeeRepositoryImpl implements CoffeeRepository {
  const CoffeeRepositoryImpl(this._dataSource);

  final DummyCoffeeDataSource _dataSource;

  @override
  List<CoffeeItem> getMenu() => _dataSource.fetchAll();
}
