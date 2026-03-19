import 'package:flutter/material.dart';

import 'package:shopping_cart/widgets/product/page_header.dart';
import 'package:shopping_cart/widgets/product/page_layout.dart';
import 'package:shopping_cart/widgets/product/product_list.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageLayout(
      header: PageHeader(
        heading: "Hello ShopNow!",
        subHeading: "Discover New Finds!",
      ),
      mainContent: ProductList(),
    );
  }
}
