import 'package:flutter/material.dart';
import 'faculty_service.dart';

class FacultyListScreen extends StatefulWidget {
  final String deptName;
  final String url;

  const FacultyListScreen({Key? key, required this.deptName, required this.url}) : super(key: key);

  @override
  State<FacultyListScreen> createState() => _FacultyListScreenState();
}

class _FacultyListScreenState extends State<FacultyListScreen> {
  final FacultyService _facultyService = FacultyService();
  late Future<List<Map<String, String>>> _facultyFuture;

  @override
  void initState() {
    super.initState();
    _loadFaculty();
  }

  void _loadFaculty() {
    setState(() {
      _facultyFuture = _facultyService.fetchFaculty(widget.url);
    });
  }

  Future<void> _handleRefresh() async {
    _loadFaculty();
    await _facultyFuture;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: Text(widget.deptName, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: const Color(0xff0095FF),
        child: FutureBuilder<List<Map<String, String>>>(
          future: _facultyFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError || !snapshot.hasData || snapshot.data![0]['name'] == 'Data Not Available') {
              return _buildErrorState(snapshot.data?[0]['designation'] ?? "Error loading data");
            }

            final list = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: list.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xff0095FF).withValues(alpha: 0.1),
                      child: const Icon(Icons.person, color: Color(0xff0095FF)),
                    ),
                    title: Text(list[index]['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(list[index]['designation']!, style: const TextStyle(color: Color(0xff0095FF))),
                        const SizedBox(height: 5),
                        Text(list[index]['description']!, maxLines: 2, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.7,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cloud_off, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(message, style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadFaculty,
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xff0095FF)),
              child: const Text("Try Again", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}