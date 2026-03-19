import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get _userId => _auth.currentUser?.uid;

  CollectionReference? get _cartRef {
    if (_userId == null) return null;
    return _firestore.collection('users').doc(_userId).collection('cart');
  }

  Future<void> addToCart(Product product, {int quantity = 1}) async {
    if (_cartRef == null) throw Exception('User not logged in');

    try {
      // Check if product already exists in cart
      String docId = 'product_${product.id}';
      DocumentSnapshot doc = await _cartRef!.doc(docId).get();

      if (doc.exists) {
        int currentQty = doc.get('quantity') ?? 0;
        await _cartRef!.doc(docId).update({'quantity': currentQty + quantity});
      } else {
        CartItem cartItem = CartItem.fromProduct(product, quantity: quantity);
        await _cartRef!.doc(docId).set({
          ...cartItem.toMap(),
          'addedAt': FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      rethrow;
    }
  }

  Stream<List<CartItem>> getCartItems() {
    if (_cartRef == null) return Stream.value([]);

    return _cartRef!
        .orderBy('addedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => CartItem.fromMap(doc.data() as Map<String, dynamic>),
              )
              .toList(),
        );
  }

  Future<void> updateQuantity(String productId, int newQuantity) async {
    if (_cartRef == null) throw Exception('User not logged in');

    try {
      if (newQuantity <= 0) {
        await removeFromCart(productId);
      } else {
        await _cartRef!.doc(productId).update({'quantity': newQuantity});
      }
    } catch (e) {
      throw e;
    }
  }

  Future<void> removeFromCart(String productId) async {
    if (_cartRef == null) throw Exception('User not logged in');

    try {
      await _cartRef!.doc(productId).delete();
    } catch (e) {
      throw e;
    }
  }

  Future<void> clearCart() async {
    if (_cartRef == null) throw Exception('User not logged in');

    try {
      QuerySnapshot snapshot = await _cartRef!.get();
      WriteBatch batch = _firestore.batch();

      for (var doc in snapshot.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();
    } catch (e) {
      print('Error clearing cart: $e');
      throw e;
    }
  }

  Stream<int> getCartCount() {
    if (_cartRef == null) return Stream.value(0);

    return _cartRef!.snapshots().map((snapshot) {
      int total = 0;
      for (var doc in snapshot.docs) {
        total += (doc.get('quantity') ?? 0) as int;
      }
      return total;
    });
  }

  Stream<double> getTotalPrice() {
    if (_cartRef == null) return Stream.value(0.0);

    return _cartRef!.snapshots().map((snapshot) {
      double total = 0.0;
      for (var doc in snapshot.docs) {
        double price = (doc.get('productPrice') ?? 0.0).toDouble();
        int qty = doc.get('quantity') ?? 0;
        total += price * qty;
      }
      return total;
    });
  }
}
