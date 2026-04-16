import 'package:flutter/material.dart';

class JobMatches extends StatelessWidget {
  const JobMatches({super.key});

  @override
  Widget build(BuildContext context) {
    final jobList = List.generate(5, (index) => "Software Intern at Company ${index + 1}");

    return Scaffold(
      appBar: AppBar(title: const Text("Recommended Jobs")),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: jobList.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.indigo.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade200,
                  blurRadius: 8,
                  offset: const Offset(2, 4),
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              leading: const Icon(Icons.business_center_rounded, color: Colors.indigo, size: 36),
              title: Text(
                jobList[index],
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              subtitle: const Text("AI-matched to your profile", style: TextStyle(fontSize: 14)),
              trailing: ElevatedButton(
                onPressed: () {},
                child: const Text("Apply"),
              ),
            ),
          );
        },
      ),
    );
  }
}
