import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'student_dashboard.dart';
import 'teacher_dashboard.dart';

class FacultySelectionScreen extends StatefulWidget {
  final String role; // 'student' or 'teacher'
  const FacultySelectionScreen({super.key, required this.role});

  @override
  State<FacultySelectionScreen> createState() => _FacultySelectionScreenState();
}

class _FacultySelectionScreenState extends State<FacultySelectionScreen> {
  final List<Map<String, dynamic>> _faculties = [
    {'name': 'CSE', 'icon': Icons.computer, 'color': Colors.blue},
    {'name': 'EEE', 'icon': Icons.electric_bolt, 'color': Colors.orange},
    {'name': 'BBA', 'icon': Icons.business, 'color': Colors.green},
    {'name': 'English', 'icon': Icons.menu_book, 'color': Colors.purple},
    {'name': 'Law', 'icon': Icons.gavel, 'color': Colors.red},
    {'name': 'Civil', 'icon': Icons.architecture, 'color': Colors.brown},
    {'name': 'Architecture', 'icon': Icons.edit_road, 'color': Colors.teal},
    {'name': 'PH', 'icon': Icons.health_and_safety, 'color': Colors.pink},
  ];

  bool _isSaving = false;

  Future<void> _selectFaculty(String deptName) async {
    setState(() => _isSaving = true);
    final user = FirebaseAuth.instance.currentUser;

    try {
      // 1. Update the user's department in Firestore
      await FirebaseFirestore.instance.collection('users').doc(user!.uid).update({
        'department': deptName,
      });

      if (mounted) {
        // 2. Route based on role
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => widget.role == 'teacher'
                ? TeacherDashboard(selectedFaculty: deptName, dept: null,)
                : Dashboard(selectedFaculty: deptName, dept: null,), // Student Dashboard
          ),
              (route) => false,
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        title: const Text("Select Your Department", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: _isSaving
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 1.1,
          ),
          itemCount: _faculties.length,
          itemBuilder: (context, index) {
            final faculty = _faculties[index];
            return InkWell(
              onTap: () => _selectFaculty(faculty['name']),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(faculty['icon'], color: faculty['color'], size: 40),
                    const SizedBox(height: 12),
                    Text(
                      faculty['name'],
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}