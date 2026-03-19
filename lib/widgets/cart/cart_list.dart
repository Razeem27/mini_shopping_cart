import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_cart/models/cart_item.dart';
import 'package:shopping_cart/services/app_provider.dart';
import 'package:shopping_cart/services/cart_service.dart';
import 'package:shopping_cart/widgets/cart/cart_item_card.dart';
import 'package:shopping_cart/widgets/helper/snackbar_notify.dart';

class CartList extends StatelessWidget {
  Future<void> handleCartAction(
    BuildContext context,
    Function actionCall,
    String message,
    String productId,
    int? newQuantity,
  ) async {
    try {
      if (newQuantity == null) {
        await actionCall(productId);
      } else {
        await actionCall(productId, newQuantity);
      }
      SnackbarNotify.customSnackBar(
        context: context,
        message: message,
        backgroundColor: Colors.green,
      );
    } catch (e) {
      SnackbarNotify.customSnackBar(
        context: context,
        message: "Failed to add to cart. Try again",
        backgroundColor: Colors.red,
      );
    }
  }

  void onDelete(BuildContext context, String productId) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Delete Item'),
          content: Text('Are you sure you want to delete?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                (productId);
                handleCartAction(
                  context,
                  CartService().removeFromCart,
                  "Product Deleted",
                  productId,
                  null,
                );
                Navigator.pop(context);
              },
              child: Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  void onDecrement(BuildContext context, String productId, int newQuantity) {
    handleCartAction(
      context,
      CartService().updateQuantity,
      "Quantity decreased",
      productId,
      newQuantity,
    );
  }

  void onIncrement(BuildContext context, String productId, int newQuantity) {
    handleCartAction(
      context,
      CartService().updateQuantity,
      "Quantity increased",
      productId,
      newQuantity,
    );
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return StreamBuilder(
      stream: appProvider.cartItemStream,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<CartItem> cartItems = snapshot.data!.toList();
          return Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                CartItem cartItem = cartItems[index];
                return CartItemCard(
                  imageUrl: cartItem.productImage,
                  name: cartItem.productName,
                  onDelete: () => onDelete(context, cartItem.productId),
                  price: cartItem.productPrice,
                  onDecrement: () => onDecrement(
                    context,
                    cartItem.productId,
                    cartItem.quantity - 1,
                  ),
                  quantity: cartItem.quantity,
                  onIncrement: () => onDecrement(
                    context,
                    cartItem.productId,
                    cartItem.quantity + 1,
                  ),
                );
              },
            ),
          );
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          return Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
