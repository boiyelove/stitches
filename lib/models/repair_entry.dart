import 'package:freezed_annotation/freezed_annotation.dart';

part 'repair_entry.freezed.dart';
part 'repair_entry.g.dart';

@freezed
class RepairEntry with _$RepairEntry {
  const factory RepairEntry({
    required String id,
    required String assetId,
    required DateTime date,
    required String description,
    String? technicianId,
    double? cost,
    double? laborHours,
    List<String>? partsUsed,
    String? status,
    DateTime? createdAt,
  }) = _RepairEntry;

  factory RepairEntry.fromJson(Map<String, dynamic> json) =>
      _$RepairEntryFromJson(json);
}
