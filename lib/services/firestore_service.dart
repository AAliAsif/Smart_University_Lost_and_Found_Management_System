import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/item_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Naya item Firestore ki 'items' collection mein save karta hai
  Future<void> addItem(ItemModel item) async {
    await _db.collection('items').add(item.toMap());
  }

  // Items live parhta hai. type: 'lost' ya 'found' (khali ho to sab items)
  Stream<List<ItemModel>> getItems({String? type}) {
    Query<Map<String, dynamic>> query = _db.collection('items');

    if (type != null) {
      query = query.where('type', isEqualTo: type);
    }

    return query.snapshots().map((snapshot) {
      final items = snapshot.docs
          .map((doc) => ItemModel.fromMap(doc.id, doc.data()))
          .toList();

      // Naye items pehle dikhane ke liye sort
      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return items;
    });
  }
}