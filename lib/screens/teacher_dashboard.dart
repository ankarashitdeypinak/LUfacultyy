import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'login_screen.dart';

class TeacherDashboard extends StatefulWidget {
  final String selectedFaculty;
  // Note: dept parameter kept to match your constructor call
  const TeacherDashboard({super.key, required this.selectedFaculty, required dynamic dept});

  @override
  State<TeacherDashboard> createState() => _TeacherDashboardState();
}

class _TeacherDashboardState extends State<TeacherDashboard> {
  int _selectedIndex = 0;

  Future<bool> _onWillPop() async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Exit App'),
        content: const Text('Do you want to close the teacher portal?'),
        actions: <Widget>[
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('No')),
          TextButton(onPressed: () => SystemNavigator.pop(), child: const Text('Yes')),
        ],
      ),
    ) ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      AppointmentListScreen(faculty: widget.selectedFaculty),
      const TeacherProfileScreen(),
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          // If true, exit app logic is handled by SystemNavigator.pop() in dialog
        }
      },
      child: Scaffold(
        body: _pages[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          selectedItemColor: Colors.blueAccent,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Appointments'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class AppointmentListScreen extends StatelessWidget {
  final String faculty;
  const AppointmentListScreen({super.key, required this.faculty});

  Future<void> _updateStatus(String docId, String status, String msg, {String? newDate, String? newTime}) async {
    Map<String, dynamic> data = {
      'status': status,
      'responseMessage': msg,
      'lastUpdated': FieldValue.serverTimestamp(),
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

    final TimeOfDay? pickedTime = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (pickedTime == null) return;

    String formattedDate = DateFormat('dd-MM-yyyy').format(pickedDate);
    String formattedTime = pickedTime.format(context);

    await _updateStatus(docId, "Rescheduled", "Teacher suggested: $formattedDate at $formattedTime", newDate: formattedDate, newTime: formattedTime);
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return FutureBuilder<DocumentSnapshot>(
      future: FirebaseFirestore.instance.collection('users').doc(user?.uid).get(),
      builder: (context, userSnap) {
        if (userSnap.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
        if (!userSnap.hasData || userSnap.data?.data() == null) return const Center(child: Text("Teacher profile not found."));

        // Get the logged in teacher's name from their profile
        String teacherName = userSnap.data?['name'] ?? "";

        return Scaffold(
          appBar: AppBar(
            title: Text("Requests for $teacherName", style: const TextStyle(fontSize: 18)),
            elevation: 0,
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          body: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('appointments')
                .where('teacherName', isEqualTo: teacherName)
                .orderBy('createdAt', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                // This captures the "Permission Denied" or "Index" errors
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text(
                      "Error: ${snapshot.error}\n\n1. Ensure you clicked the link in the error log to build the Index.\n2. Ensure your Security Rules allow teachers to read appointments.",
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              }
              if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());

              final docs = snapshot.data!.docs;
              if (docs.isEmpty) return const Center(child: Text("No bookings found for your name."));

              return ListView.builder(
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  var docId = docs[index].id;
                  var req = docs[index].data() as Map<String, dynamic>;

                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                              Expanded(
                                child: Text(req['studentName'] ?? "Unknown Student",
                                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              ),
                              _statusChip(req['status'] ?? "Pending"),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text("Dept: ${req['department'] ?? 'N/A'}", style: const TextStyle(color: Colors.grey, fontSize: 13)),
                          const Divider(height: 25),
                          Row(
                            children: [
                              const Icon(Icons.calendar_month, size: 18, color: Colors.blue),
                              const SizedBox(width: 8),
                              Text("${req['date']} at ${req['time']}", style: const TextStyle(fontWeight: FontWeight.w500)),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(child: _btn("Accept", Colors.green, () => _updateStatus(docId, "Accepted", "Confirmed!"))),
                              const SizedBox(width: 8),
                              Expanded(child: _btn("Reschedule", Colors.orange, () => _handleReschedule(context, docId))),
                              const SizedBox(width: 8),
                              Expanded(child: _btn("Decline", Colors.red, () => _updateStatus(docId, "Declined", "Teacher is busy."))),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  Widget _statusChip(String status) {
    Color c;
    switch(status) {
      case "Accepted": c = Colors.green; break;
      case "Declined": c = Colors.red; break;
      case "Rescheduled": c = Colors.orange; break;
      default: c = Colors.blue;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: c.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
      child: Text(status, style: TextStyle(color: c, fontWeight: FontWeight.bold, fontSize: 11)),
    );
  }

  Widget _btn(String txt, Color c, VoidCallback tap) {
    return SizedBox(
      height: 35,
      child: ElevatedButton(
        onPressed: tap,
        style: ElevatedButton.styleFrom(
          backgroundColor: c,
          foregroundColor: Colors.white,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(txt, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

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
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (!snapshot.hasData || snapshot.data?.data() == null) return const Center(child: Text("No profile data."));

          var data = snapshot.data!.data() as Map<String, dynamic>;
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircleAvatar(radius: 60, backgroundColor: Colors.blueAccent, child: Icon(Icons.person, size: 60, color: Colors.white)),
                  const SizedBox(height: 20),
                  Text(data['name'] ?? "No Name", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  Text(data['universityID'] ?? "No ID", style: const TextStyle(color: Colors.grey, fontSize: 16)),
                  const SizedBox(height: 5),
                  Text(data['email'] ?? "", style: const TextStyle(color: Colors.blueGrey)),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: 200,
                    child: ElevatedButton.styleFrom(backgroundColor: Colors.red).childButtons(
                      onPressed: () async {
                        await FirebaseAuth.instance.signOut();
                        if (context.mounted) {
                          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginScreen()), (r) => false);
                        }
                      },
                      child: const Text("Logout", style: TextStyle(color: Colors.white)),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Helper extension for clean logout button style
extension ButtonStyleExtension on ButtonStyle {
  ElevatedButton childButtons({required VoidCallback onPressed, required Widget child}) {
    return ElevatedButton(style: this, onPressed: onPressed, child: child);
  }
}