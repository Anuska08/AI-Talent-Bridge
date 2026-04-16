import 'package:flutter/material.dart';
import 'build_resume_screen.dart';
import 'apply_job_screen.dart';
import 'resume_score_screen.dart';
import 'career_insights_screen.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Welcome, Elina!",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 30),
              _buildDashboardCard(
                context,
                "Build Resume",
                Icons.file_copy,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const BuildResumeScreen()),
                  );
                },
              ),
              const SizedBox(height: 20),
              _buildDashboardCard(
                context,
                "Discover and Apply for Jobs",
                Icons.search,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ApplyJobScreen()),
                  );
                },
              ),
              const SizedBox(height: 20),
              _buildDashboardCard(
                context,
                "Understand and Improve Resume Score",
                Icons.assessment,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ResumeScoreScreen()),
                  );
                },
              ),
              const SizedBox(height: 20),
              _buildDashboardCard(
                context,
                "Explore Career Insights",
                Icons.insights,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CareerInsightsScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardCard(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(
                icon,
                size: 30,
                color: Colors.blueAccent,
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
