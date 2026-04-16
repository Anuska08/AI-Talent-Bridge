import 'package:flutter/material.dart';

class SearchCandidatesScreen extends StatefulWidget {
  const SearchCandidatesScreen({super.key});

  @override
  State<SearchCandidatesScreen> createState() => _SearchCandidatesScreenState();
}

class _SearchCandidatesScreenState extends State<SearchCandidatesScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> _candidates = [
    {
      'name': 'Aarav Mehta',
      'skills': 'Python, Django, AWS',
      'experience': '3 years',
      'education': 'B.Tech - CS',
    },
    {
      'name': 'Sana Kapoor',
      'skills': 'Flutter, Firebase, UI/UX',
      'experience': '2 years',
      'education': 'BCA',
    },
    {
      'name': 'Rohit Sharma',
      'skills': 'Java, Spring Boot, SQL',
      'experience': '4 years',
      'education': 'MCA',
    },
    {
      'name': 'Nikita Singh',
      'skills': 'React, Node.js, MongoDB',
      'experience': '5 years',
      'education': 'B.Tech - IT',
    },
  ];

  List<Map<String, String>> _filteredCandidates = [];

  @override
  void initState() {
    super.initState();
    _filteredCandidates = _candidates;
  }

  void _filterCandidates() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredCandidates = _candidates.where((candidate) {
        final combinedData = '${candidate['name']} ${candidate['skills']} ${candidate['experience']} ${candidate['education']}'.toLowerCase();
        return combinedData.contains(query);
      }).toList();
    });
  }

  Widget _buildCandidateCard(Map<String, String> candidate) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.person, color: Colors.white, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    candidate['name']!,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text('Skills: ${candidate['skills']}'),
                  Text('Experience: ${candidate['experience']}'),
                  Text('Education: ${candidate['education']}'),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.visibility, color: Colors.blueAccent),
              onPressed: () {
                // TODO: View full profile
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),
      appBar: AppBar(
        title: const Text("Search Candidates"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Search Candidates",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueAccent),
            ),
            const SizedBox(height: 8),
            const Text(
              "Find the right talent based on skills, experience, and more.",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: "Search by skill, experience, etc.",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _filterCandidates,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Icon(Icons.filter_alt, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Expanded(
              child: _filteredCandidates.isEmpty
                  ? const Center(
                      child: Text(
                        "No candidates found.",
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _filteredCandidates.length,
                      itemBuilder: (context, index) {
                        return _buildCandidateCard(_filteredCandidates[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
