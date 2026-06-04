class UserName {
  final String firstname;
  final String lastname;

  const UserName({required this.firstname, required this.lastname});

  factory UserName.fromJson(Map<String, dynamic> json) {
    return UserName(
      firstname: json['firstname'] as String,
      lastname: json['lastname'] as String,
    );
  }
}

class UserAddress {
  final String street;
  final String city;
  final String zipcode;
  final String country;

  const UserAddress({
    required this.street,
    required this.city,
    required this.zipcode,
    required this.country,
  });

  factory UserAddress.fromJson(Map<String, dynamic> json) {
    return UserAddress(
      street: json['street'] as String,
      city: json['city'] as String,
      zipcode: json['zipcode'] as String,
      country: json['country'] as String,
    );
  }
}

class User {
  final int id;
  final String email;
  final String username;
  final UserName name;
  final UserAddress address;
  final String phone;
  final List<int> orders;

  const User({
    required this.id,
    required this.email,
    required this.username,
    required this.name,
    required this.address,
    required this.phone,
    required this.orders,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      email: json['email'] as String,
      username: json['username'] as String,
      name: UserName.fromJson(json['name'] as Map<String, dynamic>),
      address: UserAddress.fromJson(json['address'] as Map<String, dynamic>),
      phone: json['phone'] as String,
      orders: (json['orders'] as List).map((e) => e as int).toList(),
    );
  }
}
