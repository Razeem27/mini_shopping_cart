import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shopping_cart/screens/login_screen.dart';
import 'package:shopping_cart/screens/main_navigator_screen.dart';
import 'package:shopping_cart/screens/register_screen.dart';
import 'package:shopping_cart/services/app_provider.dart';
import 'package:shopping_cart/widgets/auth/auth_wrapper.dart';
import 'firebase_options.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppProvider(), 
      child: MaterialApp(
        title: 'Shopping Cart App',
        home: AuthWrapper(),
        routes: {
          "/login": (context) => LoginScreen(),
          "/register": (context) => RegisterScreen(),
          "/main": (context) => MainNavigatorScreen(),
        },
      ),
    );
  }
}
