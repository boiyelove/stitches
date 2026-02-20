import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter/material.dart';

part 'date_range_provider.g.dart';

@riverpod
class DateRangeFilter extends _$DateRangeFilter {
  @override
  DateTimeRange? build() {
    return null;
  }

  void setRange(DateTimeRange range) {
    state = range;
  }

  void clearRange() {
    state = null;
  }
}
