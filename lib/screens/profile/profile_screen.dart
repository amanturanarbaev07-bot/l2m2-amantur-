import 'package:flutter/material.dart';
import 'package:l2m2/data/auth.dart';
import 'package:l2m2/models/user.dart';
import 'package:l2m2/screens/home/home_screen.dart';
import 'package:l2m2/screens/profile/edit_name_screen.dart';

class ProfileScreen extends StatefulWidget {
  final User user;

  const ProfileScreen({
    super.key,
    required this.user,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _logout() {
    Auth.logout();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
      (route) => false,
    );
  }

  Future<void> _editName() async {
    final newName = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => EditNameScreen(
          currentName: widget.user.name,
        ),
      ),
    );

    if (newName != null && newName.isNotEmpty) {
      setState(() {
        widget.user.name = newName;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      appBar: AppBar(
        title: const Text('My Profile'),
      ),
      body: 
      
      Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Name: ${widget.user.name}'),
            const SizedBox(height: 12),
            Text('Email: ${widget.user.email}'),
            const SizedBox(height: 12),
            Text('Phone: ${widget.user.phone}'),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _editName,
              child: const Text('Edit Name'),
            ),
            FilledButton(
              onPressed: _logout,
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}
