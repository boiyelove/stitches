import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/user.dart';
import '../analytics/analytics_service.dart';

class AuthService {
  User? _currentUser;

  User? get currentUser => _currentUser;

  Future<User> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    
    _currentUser = User(
      id: '1',
      email: email,
      name: 'Test User',
      role: email.contains('lawyer') ? UserRole.lawyer : UserRole.client,
    );
    
    return _currentUser!;
  }

  Future<User> register({
    required String email,
    required String password,
    required String name,
    required UserRole role,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    
    _currentUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      name: name,
      role: role,
    );
    
    return _currentUser!;
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
  }
}

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

class AuthStateNotifier extends StateNotifier<User?> {
  AuthStateNotifier(this.ref) : super(null);

  final Ref ref;

  Future<void> login(String email, String password) async {
    final user = await ref.read(authServiceProvider).login(email, password);
    state = user;
    
    // Log analytics
    try {
      final analytics = ref.read(analyticsServiceProvider);
      analytics.logLogin(user.id, user.role.name);
    } catch (e) {
      // Analytics not available
    }
  }

  Future<void> register({
    required String email,
    required String password,
    required String name,
    required UserRole role,
  }) async {
    final user = await ref.read(authServiceProvider).register(
          email: email,
          password: password,
          name: name,
          role: role,
        );
    state = user;
    
    // Log analytics
    try {
      final analytics = ref.read(analyticsServiceProvider);
      analytics.logEvent('user_registered', properties: {
        'user_id': user.id,
        'role': role.name,
      });
    } catch (e) {
      // Analytics not available
    }
  }

  Future<void> logout() async {
    final userId = state?.id;
    await ref.read(authServiceProvider).logout();
    state = null;
    
    // Log analytics
    if (userId != null) {
      try {
        final analytics = ref.read(analyticsServiceProvider);
        analytics.logLogout(userId);
      } catch (e) {
        // Analytics not available
      }
    }
  }
}

final authStateProvider = StateNotifierProvider<AuthStateNotifier, User?>((ref) {
  return AuthStateNotifier(ref);
});

