class UserProfile {
  final String name;
  final String email;
  final String phone;
  final String address;

  const UserProfile({
    this.name = '',
    this.email = '',
    this.phone = '',
    this.address = '',
  });

  bool get isComplete => name.trim().isNotEmpty;

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'phone': phone,
    'address': address,
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    name: json['name'] as String? ?? '',
    email: json['email'] as String? ?? '',
    phone: json['phone'] as String? ?? '',
    address: json['address'] as String? ?? '',
  );
}
