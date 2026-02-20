import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/asset.dart';
import '../repositories/asset_repository.dart';

final assetRepositoryProvider = Provider<AssetRepository>((ref) {
  return AssetRepository();
});

final assetsProvider = FutureProvider<List<Asset>>((ref) async {
  final assetRepo = ref.read(assetRepositoryProvider);
  return await assetRepo.getAllAssets();
});

final assetDetailProvider =
    FutureProvider.family<Asset?, String>((ref, assetId) async {
  final assetRepo = ref.read(assetRepositoryProvider);
  return await assetRepo.getAssetById(assetId);
});

final assetSearchProvider = StateProvider<String>((ref) => '');

final filteredAssetsProvider = FutureProvider<List<Asset>>((ref) async {
  final assetRepo = ref.read(assetRepositoryProvider);
  final searchQuery = ref.watch(assetSearchProvider);

  if (searchQuery.isEmpty) {
    return await assetRepo.getAllAssets();
  } else {
    return await assetRepo.searchAssets(searchQuery);
  }
});

class AssetFilterState {
  AssetFilterState({this.status, this.type, this.department});

  final String? status;
  final String? type;
  final String? department;

  AssetFilterState copyWith({
    String? status,
    String? type,
    String? department,
  }) {
    return AssetFilterState(
      status: status ?? this.status,
      type: type ?? this.type,
      department: department ?? this.department,
    );
  }
}

final assetFilterProvider =
    StateProvider<AssetFilterState>((ref) => AssetFilterState());
