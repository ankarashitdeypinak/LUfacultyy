import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'edit_profile.dart';
import 'login_screen.dart';

// --- Data Models ---
class Teacher {
  final String acronym;
  final String name;
  final String dept;
  final String designation;
  final List<String> offDays;

  Teacher({
    required this.acronym,
    required this.name,
    required this.dept,
    required this.designation,
    this.offDays = const ["Friday", "Saturday"],
  });
}

// --- Repositories ---
class TeacherRepository {
  static List<Teacher> allTeachers = [
    Teacher(acronym: "BAB", name: "Prof. Dr. Bashir Ahmed Bhuiyan", dept: "BBA", designation: "Dean, Faculty of BBA"),
    Teacher(acronym: "MSM", name: "Prof. Dr. Mohammad Shahansha Molla", dept: "BBA", designation: "Professor & Head"),
    Teacher(acronym: "WA", name: "Wahida Akther", dept: "BBA", designation: "Associate Professor"),
    Teacher(acronym: "AAA", name: "Anwar Ahmad Arif", dept: "BBA", designation: "Associate Professor"),
    Teacher(acronym: "MSI", name: "Md. Shamimul Islam", dept: "BBA", designation: "Associate Professor (HRM)"),
    Teacher(acronym: "HHR", name: "Md. Hafizur Rahman Khan", dept: "BBA", designation: "Assistant Professor (Finance)"),
    Teacher(acronym: "MAM", name: "Md. Abdul Muhith Chowdhury", dept: "BBA", designation: "Assistant Professor (HRM)"),
    Teacher(acronym: "FH", name: "Farhad Hossain", dept: "BBA", designation: "Assistant Professor (HRM)"),
    Teacher(acronym: "JS", name: "Jaynob Sarker", dept: "BBA", designation: "Assistant Professor (AIS)"),
    Teacher(acronym: "AY", name: "Dr. Aysa Yeasmin", dept: "BBA", designation: "Assistant Professor"),
    Teacher(acronym: "MAH", name: "Dr. M Ashraf Al Haq", dept: "BBA", designation: "Assistant Professor"),
    Teacher(acronym: "FI", name: "Fakrul Islam", dept: "BBA", designation: "Lecturer"),
    Teacher(acronym: "ASP", name: "A. S. M. Sufian Pabel", dept: "BBA", designation: "Lecturer"),
    Teacher(acronym: "MSO", name: "Md. Shafayet Shahed Ornob", dept: "BBA", designation: "Lecturer"),
    Teacher(acronym: "MUJ", name: "Moin Uddin Jilan", dept: "BBA", designation: "Lecturer"),
    Teacher(acronym: "FEM", name: "Dr. Fazly Ealahi Mamun", dept: "IST", designation: "Associate Professor"),
    Teacher(acronym: "MZR", name: "Dr. Md. Ziaur Rahman", dept: "IST", designation: "Associate Professor & Head"),
    Teacher(acronym: "MMR", name: "Md. Mamunor Rashid", dept: "IST", designation: "Lecturer"),
    Teacher(acronym: "AKA", name: "Abul Kalam Azad", dept: "IST", designation: "Lecturer"),
    Teacher(acronym: "MAM", name: "Dr. Md. Abul Mozid Miah", dept: "PH", designation: "Professor & Head"),
    Teacher(acronym: "MHB", name: "Musa. Halima Begum", dept: "PH", designation: "Associate Professor"),
    Teacher(acronym: "MRH", name: "Dr. Md. Rashidul Hasan", dept: "PH", designation: "Assistant Professor"),
    Teacher(acronym: "MR", name: "Md. Mahbubur Rahaman", dept: "THM", designation: "Associate Professor & Head"),
    Teacher(acronym: "MSI", name: "Md. Sajadul Islam Sarker", dept: "THM", designation: "Associate Professor"),
    Teacher(acronym: "AIC", name: "Md. Asraful Islam Chowdhury", dept: "THM", designation: "Assistant Professor"),
    Teacher(acronym: "JJJ", name: "Juhora Jamin Juha", dept: "THM", designation: "Assistant Professor"),
    Teacher(acronym: "IS", name: "Iehit Sharmab", dept: "THM", designation: "Assistant Professor"),
    Teacher(acronym: "SS", name: "Shadia Sharmin", dept: "THM", designation: "Lecturer"),
    Teacher(acronym: "AHA", name: "S. M. Ahoshan Habib Arnob", dept: "THM", designation: "Lecturer"),
    Teacher(acronym: "MRK", name: "Dr. Md. Rezaul Karim", dept: "English", designation: "Professor & Director, IQAC"),
    Teacher(acronym: "SA", name: "Shammi Akter", dept: "English", designation: "Associate Professor & Head"),
    Teacher(acronym: "RS", name: "Rumpa Sharmin", dept: "English", designation: "Assistant Professor"),
    Teacher(acronym: "TS", name: "Ms. Touhida Sultana", dept: "English", designation: "Assistant Professor"),
    Teacher(acronym: "AAS", name: "Ashfaque Ahmad Shovon", dept: "English", designation: "Assistant Professor"),
    Teacher(acronym: "AA", name: "Anam Ahmed", dept: "English", designation: "Lecturer"),
    Teacher(acronym: "NSD", name: "Nadia Sultana Daijy", dept: "English", designation: "Lecturer"),
    Teacher(acronym: "AO", name: "Ali Omar", dept: "English", designation: "Lecturer"),
    Teacher(acronym: "SNM", name: "Syeda Nazia Mahbuba", dept: "English", designation: "Lecturer"),
    Teacher(acronym: "OKM", name: "Omme Kulsum Mili", dept: "English", designation: "Lecturer"),
    Teacher(acronym: "SH", name: "Sanjida Haq", dept: "English", designation: "Lecturer"),
    Teacher(acronym: "ARU", name: "Ashika Rabbi Umi", dept: "English", designation: "Lecturer"),
    Teacher(acronym: "TBR", name: "Tabassum Binty Rouf", dept: "English", designation: "Lecturer"),
    Teacher(acronym: "RI", name: "Rafiqul Islam", dept: "EEE", designation: "Assistant Professor"),
    Teacher(acronym: "NMH", name: "Md. Niaz Morshedul Haque", dept: "EEE", designation: "Assistant Professor & Head"),
    Teacher(acronym: "IAC", name: "Ishmam Ahmed Chowdhury", dept: "EEE", designation: "Lecturer"),
    Teacher(acronym: "KK", name: "Kulsuma Khanum", dept: "EEE", designation: "Lecturer"),
    Teacher(acronym: "FAL", name: "Md. Faiyaj Ahmed Limon", dept: "EEE", designation: "Lecturer"),
    Teacher(acronym: "NN", name: "Navid Newaz", dept: "EEE", designation: "Lecturer"),
    Teacher(acronym: "MMP", name: "Muin Mustahasin Pritom", dept: "EEE", designation: "Lecturer"),
    Teacher(acronym: "TCS", name: "Thonmoy Chowdhury Suhel", dept: "EEE", designation: "Lecturer"),
    Teacher(acronym: "FS", name: "Fahmida Sultana", dept: "EEE", designation: "Lecturer"),
    Teacher(acronym: "STH", name: "S. M. Tanbinul Hoque", dept: "EEE", designation: "Lecturer"),
    Teacher(acronym: "MS", name: "Md. Salauddin", dept: "EEE", designation: "Lecturer"),
    Teacher(acronym: "AAM", name: "Abdullah Al- Mamun", dept: "Law", designation: "Associate Professor & Head"),
    Teacher(acronym: "MRK", name: "Md. Rezaul Karim", dept: "Law", designation: "Assistant Professor"),
    Teacher(acronym: "SS", name: "Ms. Sabera Sultana", dept: "Law", designation: "Lecturer"),
    Teacher(acronym: "KSI", name: "Khandaker Shariful Islam", dept: "Law", designation: "Lecturer"),
    Teacher(acronym: "MMH", name: "Md. Momin Hossain", dept: "Law", designation: "Lecturer"),
    Teacher(acronym: "MRH", name: "Md. Rajib Hossain", dept: "Law", designation: "Lecturer"),
    Teacher(acronym: "MM", name: "Md. Maraz Miah", dept: "Law", designation: "Lecturer"),
    Teacher(acronym: "HM", name: "Md. Hasan Mahmud", dept: "Law", designation: "Lecturer"),
    Teacher(acronym: "TSC", name: "Tanjima Siddika Chandni", dept: "Architecture", designation: "Assistant Professor"),
    Teacher(acronym: "SMA", name: "Syed Mohsin Ali", dept: "Architecture", designation: "Associate Professor & Head"),
    Teacher(acronym: "SA", name: "Salina Akther", dept: "Architecture", designation: "Assistant Professor"),
    Teacher(acronym: "BU", name: "Burhan Uddin", dept: "Architecture", designation: "Lecturer"),
    Teacher(acronym: "AS", name: "Arpan Shil", dept: "Architecture", designation: "Lecturer"),
    Teacher(acronym: "MMH", name: "Shah Mahdi Hasan", dept: "Architecture", designation: "Lecturer"),
    Teacher(acronym: "MM", name: "Mushabbir Muttaki", dept: "Architecture", designation: "Lecturer"),
    Teacher(acronym: "SAO", name: "Dr. Shabbir Ahmed Osmani", dept: "Civil", designation: "Associate Professor"),
    Teacher(acronym: "AC", name: "Amit Chakraborty", dept: "Civil", designation: "Assistant Professor & Head"),
    Teacher(acronym: "JAL", name: "Jafor Ahmed Limon", dept: "Civil", designation: "Assistant Professor"),
    Teacher(acronym: "NNP", name: "Dr. Nazmun Nahar Papri", dept: "Civil", designation: "Lecturer (Mathematics)"),
    Teacher(acronym: "MI", name: "Mominul Islam", dept: "Civil", designation: "Lecturer"),
    Teacher(acronym: "GSB", name: "Md. Golam Shahria Bhuyain", dept: "Civil", designation: "Lecturer"),
    Teacher(acronym: "NI", name: "Naimul Islam", dept: "Civil", designation: "Lecturer"),
    Teacher(acronym: "TJK", name: "Tanjila Jahan Khan", dept: "Civil", designation: "Lecturer"),
    Teacher(acronym: "ARK", name: "A R M Kamruzzaman", dept: "Civil", designation: "Lecturer"),
    Teacher(acronym: "MHS", name: "Mahdy Hassan Siddiki", dept: "Civil", designation: "Lecturer"),
    Teacher(acronym: "SB", name: "Shakib Bhuiyan", dept: "Civil", designation: "Lecturer"),
    Teacher(acronym: "SI", name: "Shafinul Islam", dept: "Civil", designation: "Lecturer"),
    Teacher(acronym: "EA", name: "Emad Ahmed", dept: "Civil", designation: "Lecturer"),
    Teacher(acronym: "NH", name: "Nabid Hasnat", dept: "Civil", designation: "Lecturer"),
    Teacher(acronym: "SAB", name: "Sabia Akter Bhuiyan", dept: "CSE", designation: "Associate Professor"),
    Teacher(acronym: "SK", name: "Dr. Shafkat Kibria", dept: "CSE", designation: "Associate Professor"),
    Teacher(acronym: "EBH", name: "Md. Ebrahim Hossain", dept: "CSE", designation: "Associate Professor"),
    Teacher(acronym: "KJH", name: "Kazi Md. Jahid Hasan", dept: "CSE", designation: "Assistant Professor & Head"),
    Teacher(acronym: "PRB", name: "Prithwiraj Bhattacharjee", dept: "CSE", designation: "Assistant Professor"),
    Teacher(acronym: "AFZ", name: "Md. Arifuzzaman", dept: "CSE", designation: "Assistant Professor"),
    Teacher(acronym: "MJR", name: "Md. Jamaner Rahaman", dept: "CSE", designation: "Assistant Professor"),
    Teacher(acronym: "JIM", name: "Md. Jehadul Islam Mony", dept: "CSE", designation: "Assistant Professor"),
    Teacher(acronym: "MSR", name: "Mohammad Shoaib Rahman", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "SAZ", name: "Shahriar Arefin Zummon", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "MNM", name: "Monjila Moni", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "SPJ", name: "Soumik Paul Jisun", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "IHA", name: "Iffat Ara Helal Akhi", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "AMD", name: "Ameya Debnath", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "ABM", name: "Abdulla Al Mahmud Mugdo", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "MNU", name: "Md Nesar Uddin Sorkar", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "MMR", name: "Md. Mizanur Rahman", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "SMD", name: "Somapika Das", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "SRR", name: "Md. Sadekur Rahman Roni", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "ASD", name: "Aushtmi Deb", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "JAC", name: "Md. Jalal Uddin Chowdhury", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "NAC", name: "Naeem Ahsan Chowdhury", dept: "CSE", designation: "Lecturer"),
    Teacher(acronym: "RWA", name: "Rezwana Afrin", dept: "CSE", designation: "Lecturer"),
  ];
}

class Dashboard extends StatefulWidget {
  final String selectedFaculty;
  const Dashboard({super.key, required this.selectedFaculty, required dept});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;
  String _searchQuery = '';

  List<Teacher> get _filteredTeachers {
    return TeacherRepository.allTeachers.where((t) {
      final matchesDept = t.dept.toUpperCase() == widget.selectedFaculty.toUpperCase();
      final matchesSearch = t.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          t.acronym.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesDept && matchesSearch;
    }).toList();
  }

  Future<bool> _onWillPop() async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Exit App"),
        content: const Text("Do you want to close the app?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("No")),
          TextButton(onPressed: () => SystemNavigator.pop(), child: const Text("Yes")),
        ],
      ),
    ) ?? false;
  }

  // Helper method to handle deletion
  Future<void> _deleteAppointment(String docId) async {
    bool confirm = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Appointment"),
        content: const Text("Are you sure you want to remove this appointment?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Cancel")),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text("Delete", style: TextStyle(color: Colors.red))),
        ],
      ),
    ) ?? false;

    if (confirm) {
      try {
        await _firestore.collection('appointments').doc(docId).delete();
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Appointment deleted")));
      } catch (e) {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  void _showMyAppointments() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
            color: Color(0xffF5F7FB),
            borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
        child: Column(
          children: [
            Container(margin: const EdgeInsets.only(top: 12), height: 4, width: 40, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text("My Appointment History", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue)),
            ),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: _firestore.collection('appointments')
                    .where('studentUid', isEqualTo: _auth.currentUser?.uid)
                    .orderBy('createdAt', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
                  if (snapshot.hasError) return Center(child: Padding(padding: const EdgeInsets.all(20), child: Text("Error: ${snapshot.error}")));
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) return const Center(child: Text("No bookings yet."));

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: snapshot.data!.docs.length,
                    itemBuilder: (context, index) {
                      var doc = snapshot.data!.docs[index];
                      var data = doc.data() as Map<String, dynamic>;
                      return Card(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          title: Text(data['teacherName'], style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text("Date: ${data['date']} at ${data['time']}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(color: _getStatusColor(data['status']), borderRadius: BorderRadius.circular(8)),
                                child: Text(data['status'], style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                                onPressed: () => _deleteAppointment(doc.id),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    if (status == "Accepted") return Colors.green;
    if (status == "Declined") return Colors.red;
    if (status == "Rescheduled") return Colors.orange;
    return Colors.blue;
  }

  void _showOffDays() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Teacher Off Days", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: _filteredTeachers.length,
                itemBuilder: (context, index) {
                  final t = _filteredTeachers[index];
                  return ListTile(
                    title: Text(t.name),
                    subtitle: Text("Off Days: ${t.offDays.join(", ")}"),
                    leading: const Icon(Icons.event_busy, color: Colors.red),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showProfile() {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
        builder: (context) {
          final user = _auth.currentUser;
          return StreamBuilder<DocumentSnapshot>(
              stream: _firestore.collection('users').doc(user?.uid).snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                var userData = snapshot.data!.data() as Map<String, dynamic>?;
                return Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircleAvatar(radius: 50, backgroundColor: Colors.blueAccent, child: Icon(Icons.person, size: 50, color: Colors.white)),
                      const SizedBox(height: 15),
                      Text(userData?['name'] ?? "User", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const Divider(height: 30),
                      ElevatedButton(
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const EditProfileScreen())),
                        child: const Text("Edit Profile"),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                        onPressed: () async {
                          await _auth.signOut();
                          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginScreen()), (r) => false);
                        },
                        child: const Text("Logout", style: TextStyle(color: Colors.white)),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                );
              }
          );
        }
    );
  }

  Future<void> _saveToFirestore(String tName, String tAcronym, DateTime date, TimeOfDay time) async {
    try {
      final userDoc = await _firestore.collection('users').doc(_auth.currentUser?.uid).get();
      final studentData = userDoc.data();

      await _firestore.collection('appointments').add({
        'teacherName': tName,
        'teacherAcronym': tAcronym,
        'studentName': studentData?['name'] ?? "Student",
        'studentUid': _auth.currentUser?.uid,
        'department': widget.selectedFaculty,
        'date': DateFormat('dd-MM-yyyy').format(date),
        'time': time.format(context),
        'status': 'Pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("✅ Booking Sent!"), backgroundColor: Colors.green));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("❌ Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        final shouldExit = await _onWillPop();
        if (shouldExit) SystemNavigator.pop();
      },
      child: Scaffold(
        backgroundColor: const Color(0xffF5F7FB),
        appBar: AppBar(
          title: Text("${widget.selectedFaculty} Portal", style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.white,
          actions: [IconButton(icon: const Icon(Icons.account_circle, color: Colors.blue), onPressed: _showProfile)],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              _buildWelcomeCard(),
              const SizedBox(height: 30),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                children: [
                  _buildCard(Icons.people_outline, "All Teachers", () => _showTeacherList(isBooking: false)),
                  _buildCard(Icons.calendar_month_outlined, "Book Now", () => _showTeacherList(isBooking: true)),
                  _buildCard(Icons.history, "My Appointments", _showMyAppointments),
                  _buildCard(Icons.event_busy, "Off Days", _showOffDays),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() => Container(
    width: double.infinity, padding: const EdgeInsets.all(30),
    decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xff0095FF), Color(0xff00D4FF)]), borderRadius: BorderRadius.circular(24)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text("Dashboard", style: TextStyle(color: Colors.white70)),
      Text("${widget.selectedFaculty} Dept", style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
    ]),
  );

  Widget _buildCard(IconData icon, String title, VoidCallback tap) => InkWell(
    onTap: tap,
    child: Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, color: Colors.blue, size: 35),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      ]),
    ),
  );

  void _showTeacherList({required bool isBooking}) {
    showModalBottomSheet(
      context: context, isScrollControlled: true, backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          height: MediaQuery.of(context).size.height * 0.8, padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                onChanged: (v) => setModalState(() => _searchQuery = v),
                decoration: InputDecoration(hintText: "Search teacher...", prefixIcon: const Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: _filteredTeachers.length,
                  itemBuilder: (context, index) {
                    final t = _filteredTeachers[index];
                    return ListTile(
                      title: Text(t.name),
                      subtitle: Text(t.designation),
                      trailing: isBooking ? ElevatedButton(onPressed: () => _startAppointmentFlow(t), child: const Text("Book")) : null,
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _startAppointmentFlow(Teacher t) async {
    final date = await showDatePicker(context: context, initialDate: DateTime.now().add(const Duration(days: 1)), firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 30)));
    if (date == null) return;
    final time = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (time == null) return;
    await _saveToFirestore(t.name, t.acronym, date, time);
  }
}