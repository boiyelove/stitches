import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/tweet.dart';

part 'draft_provider.g.dart';

@riverpod
class Drafts extends _$Drafts {
  @override
  List<Tweet> build() {
    return [];
  }

  void addDraft(Tweet tweet) {
    state = [...state, tweet];
  }

  void updateDraft(int index, Tweet tweet) {
    final newState = [...state];
    newState[index] = tweet;
    state = newState;
  }

  void removeDraft(int index) {
    final newState = [...state];
    newState.removeAt(index);
    state = newState;
  }

  void clearDrafts() {
    state = [];
  }
}
