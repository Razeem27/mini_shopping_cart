import 'package:shopping_cart/models/product.dart';

class CartItem {
  final String productId;
  final String productName;
  final String productImage;
  final double productPrice;
  int quantity;

  CartItem({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.productPrice,
    this.quantity = 1,
  });

  double get totalPrice => productPrice * quantity;

  factory CartItem.fromMap(Map<String, dynamic> data) {
    return CartItem(
      productId: data['productId'] ?? '',
      productName: data['productName'] ?? '',
      productImage: data['productImage'] ?? '',
      productPrice: (data['productPrice'] ?? 0).toDouble(),
      quantity: data['quantity'] ?? 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'productPrice': productPrice,
      'quantity': quantity,
    };
  }

  factory CartItem.fromProduct(Product product, {int quantity = 1}) {
    return CartItem(
      productId: 'product_${product.id}',
      productName: product.name,
      productImage: product.imageUrl,
      productPrice: product.price,
      quantity: quantity,
    );
  }
}
