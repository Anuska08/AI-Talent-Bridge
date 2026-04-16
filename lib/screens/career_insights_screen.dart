import 'package:flutter/material.dart';

class CareerInsightsScreen extends StatelessWidget {
  const CareerInsightsScreen({super.key});

  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueAccent),
      ),
    );
  }

  Widget buildSkillDemandCard() {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("High Demand", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.green)),
            SizedBox(height: 4),
            Text("85% Demand", style: TextStyle(fontSize: 14, color: Colors.black87)),
            SizedBox(height: 8),
            Text("Python Programming\nData Science\nSoftware Dev", style: TextStyle(fontSize: 14)),
            SizedBox(height: 8),
            Text("Proficiency in Python for data analysis and software development.", style: TextStyle(fontSize: 13)),
            SizedBox(height: 4),
            Text("Updated 2 days ago", style: TextStyle(fontSize: 12, color: Colors.grey))
          ],
        ),
      ),
    );
  }

  Widget buildJobMarketTable() {
    return Table(
      border: TableBorder.all(color: Colors.grey),
      columnWidths: const {
        0: FlexColumnWidth(2),
        1: FlexColumnWidth(2),
        2: FlexColumnWidth(1),
      },
      children: const [
        TableRow(
          decoration: BoxDecoration(color: Color(0xFFE3F2FD)),
          children: [
            Padding(padding: EdgeInsets.all(8.0), child: Text("Role", style: TextStyle(fontWeight: FontWeight.bold))),
            Padding(padding: EdgeInsets.all(8.0), child: Text("Industry", style: TextStyle(fontWeight: FontWeight.bold))),
            Padding(padding: EdgeInsets.all(8.0), child: Text("Growth", style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
        TableRow(children: [
          Padding(padding: EdgeInsets.all(8.0), child: Text("Software Engineer")),
          Padding(padding: EdgeInsets.all(8.0), child: Text("Tech")),
          Padding(padding: EdgeInsets.all(8.0), child: Text("25%")),
        ]),
        TableRow(children: [
          Padding(padding: EdgeInsets.all(8.0), child: Text("Data Scientist")),
          Padding(padding: EdgeInsets.all(8.0), child: Text("Tech")),
          Padding(padding: EdgeInsets.all(8.0), child: Text("30%")),
        ]),
        TableRow(children: [
          Padding(padding: EdgeInsets.all(8.0), child: Text("Healthcare Administrator")),
          Padding(padding: EdgeInsets.all(8.0), child: Text("Healthcare")),
          Padding(padding: EdgeInsets.all(8.0), child: Text("15%")),
        ]),
        TableRow(children: [
          Padding(padding: EdgeInsets.all(8.0), child: Text("Financial Analyst")),
          Padding(padding: EdgeInsets.all(8.0), child: Text("Finance")),
          Padding(padding: EdgeInsets.all(8.0), child: Text("10%")),
        ]),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Career Insights"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSectionTitle("Industry Trends"),
            const Text("- Market Overview: The tech industry continues to lead job creation globally.\n- Skill Demand: AI/ML, Cloud Computing, Data Science"),

            buildSectionTitle("Job Market Forecasts"),
            const Text("Top In-Demand Roles"),
            const SizedBox(height: 10),
            buildJobMarketTable(),

            buildSectionTitle("Skill Demand Analysis"),
            buildSkillDemandCard(),
            buildSkillDemandCard(),
            buildSkillDemandCard(),
            buildSkillDemandCard(),
            buildSkillDemandCard(),
          ],
        ),
      ),
    );
  }
}
