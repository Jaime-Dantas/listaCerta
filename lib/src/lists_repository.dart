import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ListsRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get _uid {
    final u = _auth.currentUser;
    if (u == null) throw StateError('Usuário não logado.');
    return u.uid;
  }

  CollectionReference<Map<String, dynamic>> get _lists =>
      _db.collection('users').doc(_uid).collection('lists');

  Stream<QuerySnapshot<Map<String, dynamic>>> watchLists() {
    return _lists.orderBy('updatedAt', descending: true).snapshots();
  }

  Future<void> createList(String name) async {
    final now = FieldValue.serverTimestamp();
    await _lists.add({
      'name': name,
      'createdAt': now,
      'updatedAt': now,
    });
  }

  Future<void> deleteListCascade(String listId) async {
    final listDoc = _lists.doc(listId);
    final itemsCol = listDoc.collection('items');

    final items = await itemsCol.get();
    final batch = _db.batch();

    for (final d in items.docs) {
      batch.delete(d.reference);
    }
    batch.delete(listDoc);

    await batch.commit();
  }
}
