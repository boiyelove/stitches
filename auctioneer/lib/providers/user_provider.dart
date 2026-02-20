import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/user.dart';

part 'user_provider.g.dart';

class UserState {
  final User? currentUser;
  final bool isAuthenticated;
  final bool isLoading;
  final String? error;

  UserState({
    this.currentUser,
    this.isAuthenticated = false,
    this.isLoading = false,
    this.error,
  });

  UserState copyWith({
    User? currentUser,
    bool? isAuthenticated,
    bool? isLoading,
    String? error,
  }) {
    return UserState(
      currentUser: currentUser ?? this.currentUser,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

@riverpod
class UserNotifier extends _$UserNotifier {
  @override
  UserState build() => UserState();

  void setUser(User? user) {
    state = UserState(
      currentUser: user,
      isAuthenticated: user != null,
    );
  }

  void setLoading(bool loading) {
    state = state.copyWith(isLoading: loading);
  }

  void setError(String? error) {
    state = state.copyWith(error: error);
  }

  void logout() {
    state = UserState();
  }
}
