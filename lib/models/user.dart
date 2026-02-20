enum UserRole { client, lawyer, admin }

class User {
  final String id;
  final String email;
  final String name;
  final UserRole role;
  final String? photoUrl;
  final String? phone;

  const User({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.photoUrl,
    this.phone,
  });

  User copyWith({
    String? id,
    String? email,
    String? name,
    UserRole? role,
    String? photoUrl,
    String? phone,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      photoUrl: photoUrl ?? this.photoUrl,
      phone: phone ?? this.phone,
    );
  }
}

