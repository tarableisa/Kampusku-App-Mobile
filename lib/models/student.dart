class Student {
  final int id;
  String name;
  String birthDate;
  String gender;
  String address;
  String email;
  String major;
  String phone;

  Student({
    required this.id,
    required this.name,
    required this.birthDate,
    required this.gender,
    required this.address,
    required this.email,
    required this.major,
    required this.phone,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'birthDate': birthDate,
      'gender': gender,
      'address': address,
      'email': email,
      'major': major,
      'phone': phone,
    };
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      name: json['name'] ?? '',
      birthDate: json['birthDate'] ?? '',
      gender: json['gender'] ?? '',
      address: json['address'] ?? '',
      email: json['email'] ?? '',
      major: json['major'] ?? '',
      phone: json['phone'] ?? '',
    );
  }
}
