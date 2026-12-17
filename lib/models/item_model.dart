import 'package:cloud_firestore/cloud_firestore.dart';

class ItemModel {
  final String id; // Firestore document ki ID
  final String title;
  final String category;
  final String color;
  final String location;
  final String description;
  final String type; // 'lost' ya 'found'
  final String status; // active, claimed, recovered, closed
  final String userId; // jis ne report kiya
  final String? imageUrl; // optional
  final DateTime createdAt;

  ItemModel({
    required this.id,
    required this.title,
    required this.category,
    required this.color,
    required this.location,
    required this.description,
    required this.type,
    required this.status,
    required this.userId,
    this.imageUrl,
    required this.createdAt,
  });

  // Dart object -> Firestore map
  // (id isme nahi hoti, wo document ka naam hoti hai)
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'color': color,
      'location': location,
      'description': description,
      'type': type,
      'status': status,
      'userId': userId,
      'imageUrl': imageUrl,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Firestore map -> Dart object
  factory ItemModel.fromMap(String id, Map<String, dynamic> map) {
    final ts = map['createdAt'];
    return ItemModel(
      id: id,
      title: map['title'] ?? '',
      category: map['category'] ?? '',
      color: map['color'] ?? '',
      location: map['location'] ?? '',
      description: map['description'] ?? '',
      type: map['type'] ?? 'lost',
      status: map['status'] ?? 'active',
      userId: map['userId'] ?? '',
      imageUrl: map['imageUrl'],
      createdAt: ts is Timestamp ? ts.toDate() : DateTime.now(),
    );
  }
}