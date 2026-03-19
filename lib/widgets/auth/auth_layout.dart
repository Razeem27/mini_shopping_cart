import 'package:flutter/material.dart';
import 'package:shopping_cart/widgets/auth/auth_background.dart';
import 'package:shopping_cart/widgets/auth/auth_header.dart';

class AuthLayout extends StatelessWidget {
  final Size size;
  final String title;
  final String subTitle;
  final Widget formWidget;
  const AuthLayout({
    super.key,
    required this.size,
    required this.title,
    required this.subTitle,
    required this.formWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AuthBackground(size: size),

        SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AuthHeader(title:title , subTitle: subTitle),
                          SizedBox(height: 15),
                          formWidget
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
