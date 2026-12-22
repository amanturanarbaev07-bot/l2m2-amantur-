import 'package:flutter/material.dart';
import 'package:l2m2/widgets/app_input.dart';

class EditNameScreen extends StatefulWidget {
  final String currentName;
  const EditNameScreen({super.key, required this.currentName});

  @override
  State<EditNameScreen> createState() => _EditNameScreenState();
}

class _EditNameScreenState extends State<EditNameScreen> {
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.currentName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  void _saveName() {
    if (_nameController.text.trim().isEmpty) {
      return;
    }
    Navigator.pop(context, _nameController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('edit name'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            AppInput(
                label: 'name', controller: _nameController, icon: Icons.person),
            SizedBox(height: 20),
            FilledButton(onPressed: _saveName, child: const Text("Save"))
          ],
        ),
      ),
    );
  }
}
