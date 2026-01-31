class User {
  final String id;
  final String email;
  final String role;
  final String? name;
  
  const User({
    required this.id,
    required this.email,
    required this.role,
    this.name,
  });
  
  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'],
    email: json['email'],
    role: json['role'],
    name: json['name'],
  );
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'role': role,
    'name': name,
  };
}