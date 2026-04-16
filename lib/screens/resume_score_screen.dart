import 'package:flutter/material.dart';

class ResumeScoreScreen extends StatelessWidget {
  const ResumeScoreScreen({super.key});

  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.blueAccent,
        ),
      ),
    );
  }

  Widget buildScoreRow(String label, int score) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 4,
            child: LinearProgressIndicator(
              value: score / 100,
              minHeight: 8,
              color: Colors.blueAccent,
              backgroundColor: Colors.grey[300],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            "$score/100",
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget buildDescription(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 4.0, bottom: 12.0),
      child: Text(
        text,
        style: const TextStyle(color: Colors.black87),
      ),
    );
  }

  Widget buildAISuggestions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildSectionTitle("AI Suggestions"),
        const Card(
          elevation: 3,
          margin: EdgeInsets.symmetric(vertical: 10),
          color: Color(0xFFF5F9FF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "🔍 Highlight measurable achievements in your experience section.",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 8),
                Text(
                  "📌 Include relevant certifications to strengthen your skills score.",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 8),
                Text(
                  "🎯 Tailor keywords to match job descriptions more closely.",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 8),
                Text(
                  "🏫 Add recent education or online courses to stay updated.",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume Score"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Your Resume Score: 78/100",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Your resume is well-structured and highlights key skills. Enhance it for improved job matches!",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const Divider(height: 30),

            buildSectionTitle("Overall Score"),
            buildScoreRow("Total", 78),

            buildSectionTitle("Skills"),
            buildScoreRow("Skills", 85),
            buildScoreRow("Keywords", 90),
            buildScoreRow("Relevance", 80),
            buildDescription("Assessed based on relevant skills mentioned, their frequency, and alignment with industry standards."),

            buildSectionTitle("Experience"),
            buildScoreRow("Experience", 70),
            buildScoreRow("Role Descriptions", 75),
            buildScoreRow("Achievements", 65),
            buildDescription("Evaluated based on work experience, responsibilities, achievements, and industry relevance mentioned in your resume."),

            buildSectionTitle("Education"),
            buildScoreRow("Education", 80),
            buildScoreRow("Institution", 85),
            buildScoreRow("Degree", 75),
            buildDescription("Assessed based on educational qualifications, degrees, and institutions."),

            buildAISuggestions(),
          ],
        ),
      ),
    );
  }
}
