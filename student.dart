class Student {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String address;

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
  });

  factory Student.fromMap(Map<String, dynamic> m, String id) => Student(
        id: id,
        name: m['name'] ?? '',
        email: m['email'] ?? '',
        phone: m['phone'] ?? '',
        address: m['address'] ?? '',
      );

  Map<String, dynamic> toMap() => {
        'name': name,
        'email': email,
        'phone': phone,
        'address': address,
      };
}
