import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'auth_provider.dart';

part 'session_provider.g.dart';

@riverpod
class Session extends _$Session {
  @override
  Future<SessionState> build() async {
    final isAuthenticated = await ref.watch(authProvider.future);
    return SessionState(
      isAuthenticated: isAuthenticated,
      isLoading: false,
    );
  }

  Future<void> checkSession() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final isAuthenticated = await ref.read(authProvider.future);
      return SessionState(
        isAuthenticated: isAuthenticated,
        isLoading: false,
      );
    });
  }

  Future<void> refreshSession() async {
    ref.invalidate(authProvider);
    await checkSession();
  }
}

class SessionState {
  final bool isAuthenticated;
  final bool isLoading;

  SessionState({
    required this.isAuthenticated,
    required this.isLoading,
  });
}
