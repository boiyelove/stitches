import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user.dart';
import '../repositories/user_repository.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository();
});

final usersProvider = FutureProvider<List<User>>((ref) async {
  final userRepo = ref.read(userRepositoryProvider);
  return await userRepo.getAllUsers();
});

final userDetailProvider =
    FutureProvider.family<User?, String>((ref, userId) async {
  final userRepo = ref.read(userRepositoryProvider);
  return await userRepo.getUserById(userId);
});
