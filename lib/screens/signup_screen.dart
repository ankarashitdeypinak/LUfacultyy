import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

// Make sure these match your actual file paths
import 'package:lufacultyy/screens/student_dashboard.dart';
import 'teacher_dashboard.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _idController = TextEditingController();

  String _selectedRole = 'Student'; // Default Role
  String _selectedDept = 'CSE'; // Default Department
  bool _isLoading = false;

  final List<String> _departments = [
    'BBA', 'IST', 'PH', 'THM', 'English', 'EEE', 'Law', 'Architecture', 'Civil', 'CSE'
  ];

  Future<void> _handleSignup() async {
    if (_emailController.text.isEmpty ||
        _passwordController.text.isEmpty ||
        _nameController.text.isEmpty) {
      _showMessage("Please fill all fields", Colors.red);
      return;
    }

    setState(() => _isLoading = true);

    try {
      // ✅ 1. Create User in Firebase Auth
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // ✅ 2. Save detailed profile to Firestore
      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'name': _nameController.text.trim(),
        'email': _emailController.text.trim(),
        'universityID': _idController.text.trim(),
        'role': _selectedRole.toLowerCase(), // saves as 'student' or 'teacher'
        'department': _selectedDept,
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (mounted) {
        _showMessage("Account Created Successfully!", Colors.green);

        // ✅ FIXED: Pop everything off the stack to reveal the AuthWrapper
        // main.dart will now automatically route them to the correct dashboard!
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    } on FirebaseAuthException catch (e) {
      _showMessage(e.message ?? "Signup Failed", Colors.red);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showMessage(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg), backgroundColor: color)
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Account"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const Text(
                "Join LU Faculty Hub",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blue)
            ),
            const SizedBox(height: 30),

            // Role Selection Toggle
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _roleButton("Student"),
                const SizedBox(width: 15),
                _roleButton("Teacher"),
              ],
            ),
            const SizedBox(height: 25),

            // Form Fields
            TextField(
                controller: _nameController,
                decoration: _inputDeco("Full Name", Icons.person)
            ),
            const SizedBox(height: 15),
            TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: _inputDeco("University Email", Icons.email)
            ),
            const SizedBox(height: 15),
            TextField(
                controller: _idController,
                decoration: _inputDeco("ID Number", Icons.badge)
            ),
            const SizedBox(height: 15),
            TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: _inputDeco("Password", Icons.lock)
            ),

            const SizedBox(height: 20),
            const Align(
                alignment: Alignment.centerLeft,
                child: Text("Select Department:", style: TextStyle(fontWeight: FontWeight.bold))
            ),
            const SizedBox(height: 10),

            // Department Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButtonFormField<String>(
                  value: _selectedDept,
                  items: _departments.map((dept) =>
                      DropdownMenuItem(value: dept, child: Text(dept))
                  ).toList(),
                  onChanged: (val) => setState(() => _selectedDept = val!),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
            _isLoading
                ? const CircularProgressIndicator()
                : SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _handleSignup,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)
                  ),
                ),
                child: const Text(
                    "Sign Up",
                    style: TextStyle(color: Colors.white, fontSize: 18)
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roleButton(String role) {
    bool isSelected = _selectedRole == role;
    return GestureDetector(
      onTap: () => setState(() => _selectedRole = role),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.grey[200],
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: isSelected ? Colors.blue : Colors.grey),
        ),
        child: Text(
          role,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDeco(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.blue),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.blue, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _idController.dispose();
    super.dispose();
  }
}