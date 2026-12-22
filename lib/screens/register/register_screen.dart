import 'package:flutter/material.dart';
import 'package:l2m2/screens/home/home_screen.dart';
import 'package:l2m2/screens/terms/terms_screen.dart';
import 'package:l2m2/theme/app_colors.dart';
import 'package:l2m2/widgets/app_input.dart';
import 'package:l2m2/models/user.dart';
import 'package:l2m2/data/auth.dart';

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
  bool _hideReaeatedPassword = true;
  int passwordStrength = 0;
  bool _acceptedTerms = false;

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

  int _checkPasswordStrength(String value) {
    final password = (value).trim();

    bool hasUppercase = RegExp(r'[A-Z]').hasMatch(password);
    bool hasLowercase = RegExp(r'[a-z]').hasMatch(password);
    int score = 0;
    if (password.length >= 8) {
      score++;
    }
    if (hasUppercase && hasLowercase) {
      score++;
    }
    if (RegExp(r'[0-9]').hasMatch(password)) {
      score++;
    }

    return score;
  }

  String? _validateRepeatedPassword(String? value) {
    final repaetedPassword = (value ?? "").trim();
    if (repaetedPassword.isEmpty) {
      return "Write your password DumbAss";
    }
    if (repaetedPassword != _paswordController.text) {
      return "Your password doesn't match BLIND";
    }
    return null;
  }

  String? _validatePhone(String? value) {
    final phone = (value ?? "").replaceAll(' ', '').trim();

    if (phone.isEmpty) {
      return 'Enter your phone number';
    }

    if (!RegExp(r'^\+996\d{9}$').hasMatch(phone)) {
      return 'Enter a valid phone number (+996 followed by 9 digits)';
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

  Future<void> _openTerms() async {
    final result = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (context) => const TermsScreen(),
        ));

    if (result == true) {
      setState(() {
        _acceptedTerms = true;
      });
    }
  }

  void _submit() {
    if (!_acceptedTerms) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("accept terms you SOB")));
      return;
    }
    if (!_formKey.currentState!.validate()) return;

    if (passwordStrength < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password must be strong!')),
      );
      return;
    }

    final user = User(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      password: _paswordController.text,
    );

    bool success = Auth.register(user);

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This email is already exist'),
        ),
      );
      return;
    }

    Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(
    builder: (context) => const HomeScreen(),
  ),
  (route) => false,
);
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
                AppInput(
                    label: 'email',
                    controller: _emailController,
                    hintText: 'example@gmail.com',
                    prefixIcon: Icon(Icons.email),
                    validator: _validateEmail),
                SizedBox(
                  height: 12,
                ),
                AppInput(
                    controller: _nameController,
                    validator: _validateName,
                    label: "Name",
                    hintText: "Ivan Zolo",
                    prefixIcon: Icon(Icons.person)),
                SizedBox(
                  height: 12,
                ),
                AppInput(
                    controller: _phoneController,
                    validator: _validatePhone,
                    label: "Phone",
                    hintText: "+996 (555) 12-34-56 ",
                    prefixIcon: Icon(Icons.phone)),
                SizedBox(
                  height: 12,
                ),
                TextFormField(
                  controller: _paswordController,
                  validator: _validatePassword,
                  onChanged: (value) {
                    setState(() {
                      passwordStrength = _checkPasswordStrength(value);
                    });
                  },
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
                  height: 12,
                ),
                TextFormField(
                  controller: _repetPassowdController,
                  validator: _validateRepeatedPassword,
                  obscureText: _hideReaeatedPassword,
                  decoration: InputDecoration(
                      labelText: "Password",
                      hintText: "Enter your password",
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: IconButton(
                        onPressed: () => setState(() {
                          _hideReaeatedPassword = !_hideReaeatedPassword;
                        }),
                        icon: Icon(_hideReaeatedPassword
                            ? Icons.visibility
                            : Icons.visibility_off),
                      )),
                ),
                SizedBox(height: 8),
                Text(
                  passwordStrength == 0
                      ? 'Password strength: None'
                      : passwordStrength == 1
                          ? 'Password strength: Weak'
                          : passwordStrength == 2
                              ? 'Password strength: Medium'
                              : 'Password strength: Strong',
                  style: TextStyle(
                    color: passwordStrength == 3
                        ? Colors.green
                        : passwordStrength == 2
                            ? Colors.orange
                            : Colors.red,
                  ),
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
                    ])),
                CheckboxListTile(
                  value: _acceptedTerms,
                  onChanged: null,
                  title: const Text("I accepting the terms"),
                  controlAffinity: ListTileControlAffinity.leading,
                )
              ],
            ),
          ),
        ));
  }
}
