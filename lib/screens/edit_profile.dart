import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lufacultyy/screens/student_dashboard.dart';
import 'teacher_dashboard.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  final _nameController = TextEditingController();
  final _idController = TextEditingController();
  String? _selectedDept;
  String? _userRole;
  bool _isLoading = true;
  bool _isUpdating = false;

  final List<String> _departments = [
    'BBA', 'IST', 'PH', 'THM', 'English', 'EEE', 'Law', 'Architecture', 'Civil', 'CSE'
  ];

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // 1. Fetch current data from Firestore
  Future<void> _loadUserData() async {
    try {
      DocumentSnapshot doc = await _db.collection('users').doc(_auth.currentUser!.uid).get();
      if (doc.exists) {
        var data = doc.data() as Map<String, dynamic>;
        setState(() {
          _nameController.text = data['name'] ?? '';
          _idController.text = data['universityID'] ?? '';
          _selectedDept = data['department'];
          _userRole = data['role']; // 'student' or 'teacher'
          _isLoading = false;
        });
      }
    } catch (e) {
      _showMsg("Error loading profile: $e", Colors.red);
    }
  }

  // 2. Update data in Firestore
  Future<void> _updateProfile() async {
    if (_nameController.text.isEmpty || _selectedDept == null) {
      _showMsg("Name and Department are required", Colors.orange);
      return;
    }

    setState(() => _isUpdating = true);

    try {
      await _db.collection('users').doc(_auth.currentUser!.uid).update({
        'name': _nameController.text.trim(),
        'universityID': _idController.text.trim(),
        'department': _selectedDept,
      });

      if (mounted) {
        _showMsg("Profile Updated!", Colors.green);

        // 3. Send user back to their specific dashboard with NEW data
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => _userRole == 'teacher'
                ? TeacherDashboard(selectedFaculty: _selectedDept!, dept: null,)
                : Dashboard(selectedFaculty: _selectedDept!, dept: null,),
          ),
              (route) => false,
        );
      }
    } catch (e) {
      _showMsg("Update failed: $e", Colors.red);
    } finally {
      if (mounted) setState(() => _isUpdating = false);
    }
  }

  void _showMsg(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: color));
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profile"), elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(radius: 50, backgroundColor: Colors.blue, child: Icon(Icons.person, size: 50, color: Colors.white)),
            ),
            const SizedBox(height: 30),

            _buildLabel("Full Name"),
            TextField(controller: _nameController, decoration: _inputStyle("Enter Name")),

            const SizedBox(height: 20),
            _buildLabel("University ID / Staff ID"),
            TextField(controller: _idController, decoration: _inputStyle("Enter ID")),

            const SizedBox(height: 20),
            _buildLabel("Department"),
            DropdownButtonFormField<String>(
              value: _selectedDept,
              items: _departments.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
              onChanged: (val) => setState(() => _selectedDept = val),
              decoration: _inputStyle("Select Department"),
            ),

            const SizedBox(height: 40),
            _isUpdating
                ? const Center(child: CircularProgressIndicator())
                : ElevatedButton(
              onPressed: _updateProfile,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: const Text("Save Changes", style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8.0),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
  );

  InputDecoration _inputStyle(String hint) => InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
  );
}