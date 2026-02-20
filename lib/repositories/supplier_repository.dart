import '../models/supplier.dart';
import '../services/database_helper.dart';
import 'base_repository.dart';

class SupplierRepository extends BaseRepository<Supplier> {
  SupplierRepository({DatabaseHelper? dbHelper})
      : super('suppliers', dbHelper: dbHelper);

  @override
  Supplier fromJson(Map<String, dynamic> json) => Supplier.fromJson(json);

  @override
  Map<String, dynamic> toJson(Supplier entity) => entity.toJson();

  @override
  String getId(Supplier entity) => entity.id;

  Future<List<Supplier>> getAllSuppliers() => getAll(orderBy: 'name ASC');

  Future<Supplier?> getSupplierById(String id) => getById(id);

  Future<void> createSupplier(Supplier supplier) => create(supplier);

  Future<void> updateSupplier(Supplier supplier) => update(supplier);

  Future<void> deleteSupplier(String id) => delete(id);
}
