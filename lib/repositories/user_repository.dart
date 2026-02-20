import '../models/user.dart';
import '../services/database_helper.dart';
import 'base_repository.dart';

class UserRepository extends BaseRepository<User> {
  UserRepository({DatabaseHelper? dbHelper})
      : super('users', dbHelper: dbHelper);

  @override
  User fromJson(Map<String, dynamic> json) => User.fromJson(json);

  @override
  Map<String, dynamic> toJson(User entity) => entity.toJson();

  @override
  String getId(User entity) => entity.id;

  Future<List<User>> getAllUsers() => getAll();

  Future<User?> getUserById(String id) => getById(id);

  Future<void> createUser(User user) => create(user);

  Future<void> updateUser(User user) => update(user);

  Future<void> deleteUser(String id) => delete(id);
}
