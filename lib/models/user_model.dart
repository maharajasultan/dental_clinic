class UserModel {
  final String name, email, phone, address, password;
  final DateTime registeredAt;

  const UserModel({required this.name, required this.email, required this.phone,
    required this.address, required this.password, required this.registeredAt});

  UserModel copyWith({String? name, String? email, String? phone,
      String? address, String? password}) {
    return UserModel(
      name: name ?? this.name, email: email ?? this.email,
      phone: phone ?? this.phone, address: address ?? this.address,
      password: password ?? this.password, registeredAt: registeredAt);
  }

  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) return '\${parts[0][0]}\${parts[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }
}