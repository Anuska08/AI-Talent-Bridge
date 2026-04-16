import 'package:flutter/material.dart';
import '../widgets/job_card.dart';

class ApplyJobScreen extends StatelessWidget {
  const ApplyJobScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> jobList = [
      {"jobTitle": "Software Engineer", "company": "TechCorp"},
      {"jobTitle": "Data Analyst", "company": "DataInsights"},
      {"jobTitle": "Product Manager", "company": "InnovateX"},
      {"jobTitle": "UI/UX Designer", "company": "Designify"},
      {"jobTitle": "Cloud Architect", "company": "SkyNetCloud"},
      {"jobTitle": "Mobile Developer", "company": "AppVerse"},
      {"jobTitle": "Machine Learning Engineer", "company": "AIWizards"},
      {"jobTitle": "DevOps Engineer", "company": "BuildOps"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Job Listings"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: jobList.length,
          itemBuilder: (context, index) {
            final job = jobList[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: JobCard(
                jobTitle: job["jobTitle"]!,
                company: job["company"]!,
              ),
            );
          },
        ),
      ),
    );
  }
}
