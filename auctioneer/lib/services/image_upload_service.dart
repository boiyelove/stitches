import 'dart:io';
import 'package:dio/dio.dart';
import 'api_service.dart';

class ImageUploadService {
  final ApiService _apiService;

  ImageUploadService(this._apiService);

  Future<String> uploadImage(File imageFile) async {
    try {
      final fileName = imageFile.path.split('/').last;
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(
          imageFile.path,
          filename: fileName,
        ),
      });

      final response = await _apiService.post('/upload/image', data: formData);
      return response.data['url'] as String;
    } catch (e) {
      throw 'Failed to upload image: $e';
    }
  }

  Future<List<String>> uploadMultipleImages(List<File> imageFiles) async {
    try {
      final urls = <String>[];
      for (final file in imageFiles) {
        final url = await uploadImage(file);
        urls.add(url);
      }
      return urls;
    } catch (e) {
      throw 'Failed to upload images: $e';
    }
  }
}
