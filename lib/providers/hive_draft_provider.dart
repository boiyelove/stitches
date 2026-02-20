import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/draft_model.dart';

part 'hive_draft_provider.g.dart';

@riverpod
Future<Box<DraftModel>> draftsBox(DraftsBoxRef ref) async {
  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(DraftModelAdapter());
  }
  return await Hive.openBox<DraftModel>('drafts');
}

@riverpod
class HiveDrafts extends _$HiveDrafts {
  @override
  Future<List<DraftModel>> build() async {
    final box = await ref.watch(draftsBoxProvider.future);
    return box.values.toList();
  }

  Future<void> saveDraft(DraftModel draft) async {
    final box = await ref.read(draftsBoxProvider.future);
    await box.add(draft);
    ref.invalidateSelf();
  }

  Future<void> deleteDraft(int index) async {
    final box = await ref.read(draftsBoxProvider.future);
    await box.deleteAt(index);
    ref.invalidateSelf();
  }

  Future<void> clearAll() async {
    final box = await ref.read(draftsBoxProvider.future);
    await box.clear();
    ref.invalidateSelf();
  }
}
