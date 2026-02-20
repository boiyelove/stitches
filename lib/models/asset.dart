import 'package:freezed_annotation/freezed_annotation.dart';

part 'asset.freezed.dart';
part 'asset.g.dart';

@freezed
class Asset with _$Asset {
  const factory Asset({
    required String id,
    required String name,
    required String type,
    required String status,
    String? serialNumber,
    String? manufacturer,
    String? model,
    String? location,
    String? department,
    DateTime? purchaseDate,
    DateTime? warrantyExpiration,
    DateTime? createdAt,
  }) = _Asset;

  factory Asset.fromJson(Map<String, dynamic> json) => _$AssetFromJson(json);
}
