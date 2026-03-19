import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_cart/services/app_provider.dart';
import 'package:shopping_cart/screens/login_screen.dart';
import 'package:shopping_cart/screens/main_navigator_screen.dart'; 

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    if (appProvider.isAuthenticated) {
      return const MainNavigatorScreen();
    } else {
      return LoginScreen();
    }
  }
}
