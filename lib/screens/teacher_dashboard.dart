import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'package:lufacultyy/main.dart';

class TeacherDashboard extends StatefulWidget {
  final String selectedFaculty;
  // Fixed constructor to match your app's navigation pattern
  const TeacherDashboard({super.key, required this.selectedFaculty, required dept});

  @override
  State<TeacherDashboard> createState() => _TeacherDashboardState();
}

class _TeacherDashboardState extends State<TeacherDashboard> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Passing the faculty to the sub-screens if needed
    final List<Widget> _pages = [
      AppointmentListScreen(faculty: widget.selectedFaculty),
      const TeacherProfileScreen(),
    ];

    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: Colors.blueAccent,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Appointments',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// --- SCREEN 1: APPOINTMENT LIST ---
class AppointmentListScreen extends StatelessWidget {
  final String faculty;
  const AppointmentListScreen({super.key, required this.faculty});

  Future<void> _updateStatus(String docId, String status, String msg, {String? newDate, String? newTime}) async {
    Map<String, dynamic> data = {
      'status': status,
      'responseMessage': msg,
    };
    if (newDate != null) data['date'] = newDate;
    if (newTime != null) data['time'] = newTime;

    await FirebaseFirestore.instance.collection('appointments').doc(docId).update(data);
  }

  Future<void> _handleReschedule(BuildContext context, String docId) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (pickedDate == null) return;

    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime == null) return;

    String formattedDate = DateFormat('dd-MM-yyyy').format(pickedDate);
    String formattedTime = pickedTime.format(context);

    await _updateStatus(
      docId,
      "Rescheduled", // Changed status to Rescheduled for clarity
      "Teacher suggested a new time: $formattedDate at $formattedTime",
      newDate: formattedDate,
      newTime: formattedTime,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("$faculty Appointments"),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: StreamBuilder<QuerySnapshot>(
        // FILTER: Only show appointments for this specific department
        stream: FirebaseFirestore.instance
            .collection('appointments')
            .where('department', isEqualTo: faculty)
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return Center(child: Text("Error: ${snapshot.error}"));
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text("No appointment requests yet."));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              var docId = docs[index].id;
              var req = docs[index].data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("To: ${req['teacherName']}", style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: _getStatusColor(req['status']).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(req['status'], style: TextStyle(color: _getStatusColor(req['status']), fontWeight: FontWeight.bold, fontSize: 12)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text("From: ${req['studentName']}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                          const SizedBox(width: 8),
                          Text("${req['date']} at ${req['time']}"),
                        ],
                      ),
                      const Divider(height: 30),
                      Row(
                        children: [
                          Expanded(child: _actionBtn("Accept", Colors.green, () => _updateStatus(docId, "Accepted", "Request Accepted"))),
                          const SizedBox(width: 8),
                          Expanded(child: _actionBtn("Reschedule", Colors.orange, () => _handleReschedule(context, docId))),
                          const SizedBox(width: 8),
                          Expanded(child: _actionBtn("Decline", Colors.red, () => _updateStatus(docId, "Declined", "Teacher is unavailable"))),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _actionBtn(String label, Color color, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(vertical: 8),
      ),
      child: Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case "Accepted": return Colors.green;
      case "Declined": return Colors.red;
      case "Rescheduled": return Colors.orange;
      case "Pending": return Colors.blue;
      default: return Colors.grey;
    }
  }
}

// --- SCREEN 2: TEACHER PROFILE ---
class TeacherProfileScreen extends StatelessWidget {
  const TeacherProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Teacher Profile"), centerTitle: true),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection('users').doc(user?.uid).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          var userData = snapshot.data!.data() as Map<String, dynamic>?;
          String name = userData?['name'] ?? "Teacher Name";
          String dept = userData?['department'] ?? "Faculty";
          String id = userData?['universityID'] ?? "ID N/A";

          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                const SizedBox(height: 20),
                const CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.blueAccent,
                  child: Icon(Icons.person, size: 60, color: Colors.white),
                ),
                const SizedBox(height: 20),
                Text(name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text(user?.email ?? "", style: const TextStyle(color: Colors.grey, fontSize: 16)),
                const SizedBox(height: 10),
                Chip(label: Text(dept, style: const TextStyle(color: Colors.white)), backgroundColor: Colors.blueAccent),
                const Divider(height: 50),
                _profileTile(Icons.badge, "University ID", id),
                _profileTile(Icons.email, "Email Address", user?.email ?? ""),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      await FirebaseAuth.instance.signOut();
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const AuthWrapper()),
                              (route) => false
                      );
                    },
                    icon: const Icon(Icons.logout),
                    label: const Text("Sign Out"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _profileTile(IconData icon, String title, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title, style: const TextStyle(color: Colors.grey, fontSize: 14)),
      subtitle: Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
    );
  }
}