import 'package:freezed_annotation/freezed_annotation.dart';

part 'part.freezed.dart';
part 'part.g.dart';

@freezed
class Part with _$Part {
  const factory Part({
    required String id,
    required String name,
    required int quantity,
    required int reorderLevel,
    String? sku,
    String? category,
    String? supplierId,
    double? unitCost,
    String? location,
    DateTime? createdAt,
  }) = _Part;

  factory Part.fromJson(Map<String, dynamic> json) => _$PartFromJson(json);
}
