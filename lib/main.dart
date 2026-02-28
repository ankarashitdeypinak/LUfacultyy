import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:lufacultyy/screens/teacher_dashboard.dart';
import 'firebase_options.dart';
import 'screens/welcome_screen.dart';
import 'screens/student_dashboard.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LU Faculty Hub',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Show loading while checking auth state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Color(0xffF5F7FB),
            body: Center(child: CircularProgressIndicator(color: Color(0xff0095FF))),
          );
        }

        // No user = Welcome screen
        if (!snapshot.hasData) {
          return const WelcomeScreen();
        }

        // User logged in = Check role & department from Firestore
        return UserRoleChecker(userId: snapshot.data!.uid);
      },
    );
  }
}

class UserRoleChecker extends StatelessWidget {
  final String userId;
  const UserRoleChecker({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('users').doc(userId).snapshots(),
      builder: (context, snapshot) {
        // Loading while fetching user document
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Color(0xffF5F7FB),
            body: Center(child: CircularProgressIndicator(color: Color(0xff0095FF))),
          );
        }

        // ✅ User document exists - Use WHATEVER department user chose during signup
        if (snapshot.hasData && snapshot.data!.exists) {
          final data = snapshot.data!.data() as Map<String, dynamic>;
          final role = data['role'] ?? 'student';  // 'student' or 'teacher'
          final department = data['department'] ?? 'CSE';  // WHATEVER USER SELECTED

          print('🔍 User Role: $role, Department: $department'); // Debug log

          return role == 'teacher'
              ? TeacherDashboard(selectedFaculty: department, dept: null,)  // User's chosen dept
              : Dashboard(selectedFaculty: department, dept: null,);       // User's chosen dept
        }

        // Fallback - No user document yet (very rare)
        return const Scaffold(
          body: Center(child: Text('Creating profile...')),
        );
      },
    );
  }
}
