import 'package:flutter/material.dart';
import 'candidate_profile_screen.dart';

class PostJobScreen extends StatefulWidget {
  const PostJobScreen({super.key});

  @override
  State<PostJobScreen> createState() => _PostJobScreenState();
}

class _PostJobScreenState extends State<PostJobScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _jobTitleController = TextEditingController();
  final TextEditingController _jobDescriptionController = TextEditingController();
  final TextEditingController _skillsController = TextEditingController();
  final TextEditingController _preferredQualificationsController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _minSalaryController = TextEditingController();
  final TextEditingController _maxSalaryController = TextEditingController();
  String _employmentType = 'Full-time';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Post a New Job"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildTextField("Job Title", _jobTitleController, false),
                _buildTextField("Job Description", _jobDescriptionController, true),
                _buildTextField("Skills Required", _skillsController, false),
                _buildTextField("Preferred Qualifications", _preferredQualificationsController, true),
                _buildTextField("Location", _locationController, false),
                Row(
                  children: [
                    Expanded(child: _buildTextField("Min Salary", _minSalaryController, false)),
                    const SizedBox(width: 10),
                    Expanded(child: _buildTextField("Max Salary", _maxSalaryController, false)),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: DropdownButtonFormField<String>(
                    value: _employmentType,
                    decoration: InputDecoration(
                      labelText: "Employment Type",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    items: ['Full-time', 'Part-time', 'Contract', 'Internship']
                        .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _employmentType = value!;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text("Next", style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, bool isMultiline) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        maxLines: isMultiline ? 5 : 1,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'This field is required';
          }
          return null;
        },
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CandidateProfileScreen(
            jobDetails: {
              "jobTitle": _jobTitleController.text,
              "description": _jobDescriptionController.text,
              "skills": _skillsController.text,
              "preferredQualifications": _preferredQualificationsController.text,
              "location": _locationController.text,
              "minSalary": _minSalaryController.text,
              "maxSalary": _maxSalaryController.text,
              "employmentType": _employmentType,
            },
          ),
        ),
      );
    }
  }
}
