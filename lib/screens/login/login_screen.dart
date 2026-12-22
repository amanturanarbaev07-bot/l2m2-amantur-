import 'package:flutter/material.dart';
import 'package:l2m2/screens/home/home_screen.dart';
import 'package:l2m2/screens/register/register_screen.dart';
import 'package:l2m2/screens/terms/terms_screen.dart';
import 'package:l2m2/theme/app_colors.dart';
import 'package:l2m2/widgets/app_input.dart';
import 'package:l2m2/data/auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() {
    return _LoginScreenState();
  }
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() {
    bool success = Auth.login(emailController.text, passwordController.text);

    if (success) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Wrong email or password dumbAss")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Login"),
        ),
        body: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppInput(
                    label: 'Email',
                    icon: Icons.email,
                    controller: emailController),
                SizedBox(height: 20),
                AppInput(
                    label: 'Password',
                    icon: Icons.password,
                    isPassword: true,
                    controller: passwordController),
                SizedBox(height: 20),
                FilledButton(
                    style: FilledButton.styleFrom(
                        backgroundColor: AppColors.bananaDark,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18)),
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 32)),
                    onPressed: login,
                    child: const Text('Login')),
                SizedBox(height: 20),
                RichText(
                  text: TextSpan(
                      style: TextStyle(color: AppColors.text, fontSize: 12),
                      children: [
                        const TextSpan(text: " No account"),
                        WidgetSpan(
                            alignment: PlaceholderAlignment.baseline,
                            baseline: TextBaseline.alphabetic,
                            child: GestureDetector(
                                //smth need here
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const RegisterScreen()));
                                },
                                child: Text(
                                  " Create",
                                  style: TextStyle(
                                    color: AppColors.accent,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )))
                      ]),
                )
              ],
            )));
  }
}
