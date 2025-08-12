import 'package:event/auth/login_screen.dart';
import 'package:event/firebase_service.dart';
import 'package:event/home_screen.dart';
import 'package:event/l10n/app_localizations.dart';
import 'package:event/nav_bar_icon.dart';
import 'package:event/providers/user_provider.dart';
import 'package:event/ui_utlis.dart';
import 'package:event/widgets/default_elevated_buttom.dart';
import 'package:event/widgets/default_text_from_filed.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  static const String routeName = "/register";

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset:
          false, //دا لما الكيبورد بيظهر بيضغط محتوي اللسكرين انا عملتوا فولس عشان مش يضغطها
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: formKey,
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
                validator: (value) {
                  if (value == null || value.length < 4) {
                    return "Invalid name";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              DefaultTextFromFiled(
                hintText: "Email",
                preFixIconImageName: "email",
                controller: emailController,
                validator: (value) {
                  if (value == null || value.length < 5) {
                    return "Invalid email";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              DefaultTextFromFiled(
                hintText: "Password",
                preFixIconImageName: "password",
                controller: passwordController,
                validator: (value) {
                  if (value == null || value.length < 8) {
                    return "Password must be at least 8 characters";
                  }
                  return null;
                },
                isPassword: true,
              ),
              SizedBox(height: 24),
              DefaultElevatedButtom(
                label: AppLocalizations.of(context)!.createAccount,
                onPressed: register,
              ),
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
                    child: Text(AppLocalizations.of(context)!.login),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void register() {
    if (formKey.currentState!.validate()) {
      FirebaseService.register(
            name: nameController.text,
            email: emailController.text,
            password: passwordController.text,
          )
          .then((user) {
            Provider.of<UserProvider>(
              context,
              listen: false,
            ).updateCurrentUser(user);
            Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
          })
          .catchError((error) {
            String? errorMessage;
            if (error is FirebaseAuthException) {
              errorMessage = error.message;
            }
            UiUtlis.showErrorMessage(errorMessage);
          });
    }
  }
}
