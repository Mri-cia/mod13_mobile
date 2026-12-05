import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  // Controller implementation goes here
  final CollectionReference _users = FirebaseFirestore.instance.collection(
    'users',
  );

  Stream<QuerySnapshot> getItemsStream() {
    return _users.snapshots();
  }

  Future<DocumentReference> createUser(String name, String description) {
    return _users.add({
      'name': name,
      'description': description,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
