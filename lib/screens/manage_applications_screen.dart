import 'package:flutter/material.dart';

class ManageApplicationsScreen extends StatelessWidget {
  const ManageApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Applications"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Track and Manage Applications",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            // Dummy Data for application status
            ListView.builder(
              shrinkWrap: true,
              itemCount: 5,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text("Candidate #$index"),
                  subtitle: Text("Status: Interviewing"),
                  trailing: ElevatedButton(
                    onPressed: () {
                      // TODO: Update application status
                    },
                    child: const Text("Update Status"),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
