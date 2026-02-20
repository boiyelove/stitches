import 'package:freezed_annotation/freezed_annotation.dart';

part 'schedule_preset.freezed.dart';
part 'schedule_preset.g.dart';

@freezed
class SchedulePreset with _$SchedulePreset {
  const factory SchedulePreset({
    required int id,
    required String name,
    required String relativeTime,
  }) = _SchedulePreset;

  factory SchedulePreset.fromJson(Map<String, dynamic> json) =>
      _$SchedulePresetFromJson(json);
}
