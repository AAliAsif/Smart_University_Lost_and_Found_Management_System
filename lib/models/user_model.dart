import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String name;
  final String email;
  final String role;
  final DateTime createdAt;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.role,
    required this.createdAt,
  });

  // Dart object -> Firestore map (database mein save karne ke liye)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'role': role,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Firestore map -> Dart object (database se parhne ke liye)
  factory UserModel.fromMap(String uid, Map<String, dynamic> map) {
    final ts = map['createdAt'];
    return UserModel(
      uid: uid,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      role: map['role'] ?? 'student',
      createdAt: ts is Timestamp ? ts.toDate() : DateTime.now(),
    );
  }
}