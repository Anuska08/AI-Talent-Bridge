import 'package:flutter/material.dart';

class CandidateProfileScreen extends StatefulWidget {
  final Map<String, String> jobDetails;

  const CandidateProfileScreen({super.key, required this.jobDetails});

  @override
  State<CandidateProfileScreen> createState() => _CandidateProfileScreenState();
}

class _CandidateProfileScreenState extends State<CandidateProfileScreen> {
  String _experienceLevel = 'Entry-level';
  String _educationLevel = "Bachelor's";
  final TextEditingController _requiredSkillsController = TextEditingController();
  final TextEditingController _preferredCertificationsController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Define Candidate Profile"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildDropdown("Experience Level", ['Entry-level', 'Mid-level', 'Senior'], _experienceLevel, (val) {
                setState(() => _experienceLevel = val!);
              }),
              _buildDropdown("Education Level", ['High School', "Bachelor's", "Master's", "PhD"], _educationLevel, (val) {
                setState(() => _educationLevel = val!);
              }),
              _buildTextField("Required Skills", _requiredSkillsController, true),
              _buildTextField("Preferred Certifications or Qualifications", _preferredCertificationsController, true),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitCandidateProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text("Submit", style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> items, String value, ValueChanged<String?> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
        items: items.map((val) => DropdownMenuItem(value: val, child: Text(val))).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, bool isMultiline) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: TextFormField(
        controller: controller,
        maxLines: isMultiline ? 5 : 1,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  void _submitCandidateProfile() {
    final candidateProfile = {
      "experienceLevel": _experienceLevel,
      "educationLevel": _educationLevel,
      "requiredSkills": _requiredSkillsController.text,
      "preferredCertifications": _preferredCertificationsController.text,
    };

    // Example: Combine and print both parts
    final fullJobData = {
      "jobDetails": widget.jobDetails,
      "candidateProfile": candidateProfile,
    };

    print("Full Job Data: $fullJobData");

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Job & Candidate Profile Submitted!")),
    );

    // Navigate back or to another screen if needed
  }
}
