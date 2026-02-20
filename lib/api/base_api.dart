import '../services/api_service.dart';

abstract class BaseApi {
  BaseApi(this.apiService);

  final ApiService apiService;

  Future<T?> getSingle<T>(
    String path,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      final response = await apiService.get(path);
      if (response.statusCode == 200) {
        return fromJson(response.data as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<List<T>> getList<T>(
    String path,
    String dataKey,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      final response = await apiService.get(path);
      if (response.statusCode == 200) {
        final data = response.data[dataKey] as List<dynamic>;
        return data.map((json) => fromJson(json as Map<String, dynamic>)).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  Future<T?> post<T>(
    String path,
    Map<String, dynamic> data,
    T Function(Map<String, dynamic>) fromJson, {
    int successCode = 201,
  }) async {
    try {
      final response = await apiService.post(path, data: data);
      if (response.statusCode == successCode || response.statusCode == 200) {
        return fromJson(response.data as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<T?> put<T>(
    String path,
    Map<String, dynamic> data,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      final response = await apiService.put(path, data: data);
      if (response.statusCode == 200) {
        return fromJson(response.data as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<bool> deleteResource(String path) async {
    try {
      final response = await apiService.delete(path);
      return response.statusCode == 204 || response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}
