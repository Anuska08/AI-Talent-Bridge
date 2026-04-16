import 'package:flutter/material.dart';

class ResumeBuilderForm extends StatefulWidget {
  const ResumeBuilderForm({super.key});

  @override
  _ResumeBuilderFormState createState() => _ResumeBuilderFormState();
}

class _ResumeBuilderFormState extends State<ResumeBuilderForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _skillsController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _skillsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: "Full Name"),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter your name";
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: _skillsController,
            decoration: const InputDecoration(labelText: "Skills"),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter your skills";
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                // Handle resume creation logic
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Resume Created")),
                );
              }
            },
            child: const Text("Create Resume"),
          ),
        ],
      ),
    );
  }
}
