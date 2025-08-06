import 'package:event/auth/login_screen.dart';
import 'package:event/firebase_service.dart';
import 'package:event/home_screen.dart';
import 'package:event/nav_bar_icon.dart';
import 'package:event/widgets/default_elevated_buttom.dart';
import 'package:event/widgets/default_text_from_filed.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  static const String routeName = "/register";

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/splash.png",
              height: MediaQuery.sizeOf(context).height * .2,
              fit: BoxFit.fill,
            ),
            SizedBox(height: 24),
            DefaultTextFromFiled(
              hintText: "Name",
              preFixIconImageName: "name",
              controller: nameController,
            ),
            SizedBox(height: 16),
            DefaultTextFromFiled(
              hintText: "Email",
              preFixIconImageName: "email",
              controller: emailController,
            ),
            SizedBox(height: 16),
            DefaultTextFromFiled(
              hintText: "Password",
              preFixIconImageName: "password",
              controller: passwordController,
            ),
            SizedBox(height: 24),
            DefaultElevatedButtom(label: "Create Account", onPressed: register),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already Have Account ?",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton(
                  onPressed: () => Navigator.of(
                    context,
                  ).pushReplacementNamed(LoginScreen.routeName),
                  child: Text("Login"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void register() {
    FirebaseService.register(
      name: nameController.text,
      email: emailController.text,
      password: passwordController.text,
    ).then((user) {
      Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
    });
  }
}
