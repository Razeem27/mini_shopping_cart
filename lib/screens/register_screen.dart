
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_cart/services/app_provider.dart';
import 'package:shopping_cart/widgets/auth/auth_layout.dart';
import 'package:shopping_cart/widgets/auth/form_card.dart';
import 'package:shopping_cart/widgets/helper/snackbar_notify.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _isLoading = false;
  String? _errorMessage;

  void onSubmit(String email, String password) async {
    setState(() {
      _isLoading = true;
    });
    final appProvider = Provider.of<AppProvider>(context, listen: false);

    bool success = await appProvider.register(email, password);

    if (success) {
      Navigator.pushReplacementNamed(context, "/main");
    } else {
      SnackbarNotify.customSnackBar(
        context: context,
        message: "Register failed. Try again.",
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
      appBar: AppBar(title: Text("registration screen")),
      body: Stack(
        children: [
          AuthLayout(
            size: size,
            title: "Join Us",
            subTitle: "Create new Account",
            formWidget: FormCard(
              title: "Register",
              onSubmit: onSubmit,
              primaryButtonText: "Register",
              secondButtonText: "Back to login",
              onPressSecondBtn: () {
                Navigator.pushNamed(context, "/login");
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
      bottomSheet: (_errorMessage != null)
          ? Container(
              color: Colors.red,
              padding: const EdgeInsets.all(8.0),
              child: Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.white),
              ),
            )
          : null,
    );
  }
}
