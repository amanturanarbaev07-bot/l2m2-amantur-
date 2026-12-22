import 'package:flutter/material.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Terms and Conditions'),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(children: [
                      const Text(
                        '1. You must provide correct information.\n\n'
                        '2. Keep your password private.\n\n'
                        '3. You are responsible for your account.\n\n'
                        '4. Do not use the application for illegal activities.',
                      ),
                      SizedBox(height: 20),
                      FilledButton(
                        iconAlignment: IconAlignment.start,
                        onPressed: () {
                          Navigator.pop(context, true);
                        },
                        child: const Text('Accept'),
                      ),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
