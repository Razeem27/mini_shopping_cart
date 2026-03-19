
import 'package:cloud_firestore/cloud_firestore.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  Stream<List<Map<String,dynamic>>> getProducts (){
    return _firestore.collection("products").orderBy("name").snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => {...doc.data(), 'docId': doc.id})
              .toList(),
        );
  }
}
