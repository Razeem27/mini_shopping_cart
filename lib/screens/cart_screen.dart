import 'package:flutter/material.dart';
import 'package:shopping_cart/widgets/cart/cart_list.dart';
import 'package:shopping_cart/widgets/product/page_header.dart';
import 'package:shopping_cart/widgets/product/page_layout.dart';

class CartScreen extends StatelessWidget {
  CartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageLayout(
      header: PageHeader(heading: "Checkout", subHeading: "Review Your items"),
      mainContent: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [CartList()]),
      ),
    );
  }
}
