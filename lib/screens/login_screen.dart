import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_cart/services/app_provider.dart';
import 'package:shopping_cart/widgets/auth/auth_layout.dart';
import 'package:shopping_cart/widgets/auth/form_card.dart';
import 'package:shopping_cart/widgets/helper/snackbar_notify.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;

  void onSubmit(String email, String password) async {
    setState(() {
      _isLoading = true;
    });

    final appProvider = Provider.of<AppProvider>(context, listen: false);
    bool success = await appProvider.login(email, password);

    if (success) {
      Navigator.pushReplacementNamed(context, "/main");
    } else {
      SnackbarNotify.customSnackBar(
        context: context,
        message: "Login failed. Check credentials.",
        backgroundColor: Colors.red,
      );
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(title: Text("login Screen")),
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          AuthLayout(
            size: size,
            title: "Hello",
            subTitle: "Welcom Back",
            formWidget: FormCard(
              title: "Login",
              onSubmit: onSubmit,
              primaryButtonText: "Login",
              secondButtonText: "Create New Account",
              onPressSecondBtn: () {
                Navigator.pushNamed(context, "/register");
              },
            ),
          ),
          if (_isLoading)
            Container(
              color: Colors.black26,
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}
