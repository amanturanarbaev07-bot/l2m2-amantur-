import 'package:flutter/material.dart';
import 'package:l2m2/theme/app_colors.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreen();
}

class _RegisterScreen extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _paswordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _repetPassowdController = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _paswordController.dispose();
    _repetPassowdController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    final name = (value ?? "").trim();
    if (name.isEmpty) return "Enter you name DumbAsss";
    return null;
  }

  String? _validatePassword(String? value) {
    final password = (value ?? "").trim();
    if (password.isEmpty) return "Enter you Password DumbAsss";
    if (password.contains(" ")) return "Password without spaces";
    if (password.length < 8) return "Your is too short";
    if (!password.contains(RegExp((r'[A-Za-z]')))) return "add Latin letter";

    return null;
  }

  String? _validateRepeatedPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Write your password DumbAss";
    }
    if (value != _paswordController.text) {
      return "Your password doesn't match BLIND";
    }
    return null;
  }

  String? _validateEmail(String? value) {
    final email = (value ?? "").trim();
    if (email.isEmpty) return "Enter you email DumbAsss";

    final pattern = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!pattern.hasMatch(email)) return "Wrong email";
    return null;
  }

  void _openTerms() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("here is your terms")));
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Registrated Succesfully, ${_nameController.text}!")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.background,
          title: const Text('Registration'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Material(
                  elevation: 18,
                  shadowColor: AppColors.milkDark,
                  borderRadius: BorderRadius.circular(18),
                ),
                TextFormField(
                  controller: _emailController,
                  validator: _validateEmail,
                  decoration: InputDecoration(
                      labelText: "email",
                      hintText: "example@gmail.com",
                      prefixIcon: Icon(Icons.email)),
                ),
                SizedBox(
                  height: 12,
                ),
                TextFormField(
                    controller: _nameController,
                    validator: _validateName,
                    decoration: InputDecoration(
                        labelText: "Name",
                        hintText: "Ivan Zolo",
                        prefixIcon: Icon(Icons.person))),
                SizedBox(
                  height: 12,
                ),
                TextFormField(
                  controller: _paswordController,
                  validator: _validatePassword,
                  obscureText: _hidePassword,
                  decoration: InputDecoration(
                      labelText: "Password",
                      hintText: "Enter your password",
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: IconButton(
                        onPressed: () => setState(() {
                          _hidePassword = !_hidePassword;
                        }),
                        icon: Icon(_hidePassword
                            ? Icons.visibility
                            : Icons.visibility_off),
                      )),
                ),
                SizedBox(
                  height: 20,
                ),
                FilledButton(
                    style: FilledButton.styleFrom(
                        backgroundColor: AppColors.bananaDark,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18)),
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 32)),
                    onPressed: _submit,
                    child: const Text(
                      "Registred",
                      style: TextStyle(color: AppColors.text),
                    )),
                RichText(
                    text: TextSpan(
                        style: TextStyle(color: AppColors.text, fontSize: 12),
                        children: [
                      const WidgetSpan(
                          child: Icon(
                        Icons.lock,
                        size: 16,
                        color: AppColors.text,
                      )),
                      const TextSpan(text: "  by clicking you're agreeing"),
                      WidgetSpan(
                          alignment: PlaceholderAlignment.baseline,
                          baseline: TextBaseline.alphabetic,
                          child: GestureDetector(
                            onTap: _openTerms,
                            child: Text(' terms',
                                style: TextStyle(
                                    color: AppColors.accent,
                                    fontWeight: FontWeight.bold)),
                          ))
                    ]))
              ],
            ),
          ),
        ));
  }
}
