import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/part.dart';
import '../models/supplier.dart';
import '../repositories/part_repository.dart';
import '../repositories/supplier_repository.dart';

final partRepositoryProvider = Provider<PartRepository>((ref) {
  return PartRepository();
});

final supplierRepositoryProvider = Provider<SupplierRepository>((ref) {
  return SupplierRepository();
});

final partsProvider = FutureProvider<List<Part>>((ref) async {
  final partRepo = ref.read(partRepositoryProvider);
  return await partRepo.getAllParts();
});

final partDetailProvider =
    FutureProvider.family<Part?, String>((ref, partId) async {
  final partRepo = ref.read(partRepositoryProvider);
  return await partRepo.getPartById(partId);
});

final lowStockPartsProvider = FutureProvider<List<Part>>((ref) async {
  final partRepo = ref.read(partRepositoryProvider);
  return await partRepo.getLowStockParts();
});

final suppliersProvider = FutureProvider<List<Supplier>>((ref) async {
  final supplierRepo = ref.read(supplierRepositoryProvider);
  return await supplierRepo.getAllSuppliers();
});

final supplierDetailProvider =
    FutureProvider.family<Supplier?, String>((ref, supplierId) async {
  final supplierRepo = ref.read(supplierRepositoryProvider);
  return await supplierRepo.getSupplierById(supplierId);
});
