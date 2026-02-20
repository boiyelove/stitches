import '../models/asset.dart';
import 'base_api.dart';

class AssetApi extends BaseApi {
  AssetApi(super.apiService);

  Future<List<Asset>> getAssets() => getList('/assets', 'assets', Asset.fromJson);

  Future<Asset?> getAsset(String id) => getSingle('/assets/$id', Asset.fromJson);

  Future<Asset?> createAsset(Asset asset) => post('/assets', asset.toJson(), Asset.fromJson);

  Future<Asset?> updateAsset(Asset asset) => put('/assets/${asset.id}', asset.toJson(), Asset.fromJson);

  Future<bool> deleteAsset(String id) => deleteResource('/assets/$id');
}
