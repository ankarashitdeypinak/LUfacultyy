import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'edit_profile.dart';
import 'package:lufacultyy/main.dart';

// --- Data Models ---
class Teacher {
  final String acronym;
  final String name;
  final String dept;
  final String designation;
  final String cell;
  final String email;

  Teacher({
    required this.acronym,
    required this.name,
    required this.dept,
    required this.designation,
    this.cell = "N/A",
    this.email = "N/A"
  });
}

// --- Repositories ---
class TeacherRepository {
  static List<Teacher> allTeachers = [
    // --- BBA ---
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

    // --- IST ---
    Teacher(acronym: "FEM", name: "Dr. Fazly Ealahi Mamun", dept: "IST", designation: "Associate Professor"),
    Teacher(acronym: "MZR", name: "Dr. Md. Ziaur Rahman", dept: "IST", designation: "Associate Professor & Head"),
    Teacher(acronym: "MMR", name: "Md. Mamunor Rashid", dept: "IST", designation: "Lecturer"),
    Teacher(acronym: "AKA", name: "Abul Kalam Azad", dept: "IST", designation: "Lecturer"),

    // --- PH ---
    Teacher(acronym: "MAM", name: "Dr. Md. Abul Mozid Miah", dept: "PH", designation: "Professor & Head"),
    Teacher(acronym: "MHB", name: "Musa. Halima Begum", dept: "PH", designation: "Associate Professor"),
    Teacher(acronym: "MRH", name: "Dr. Md. Rashidul Hasan", dept: "PH", designation: "Assistant Professor"),

    // --- THM ---
    Teacher(acronym: "MR", name: "Md. Mahbubur Rahaman", dept: "THM", designation: "Associate Professor & Head"),
    Teacher(acronym: "MSI", name: "Md. Sajadul Islam Sarker", dept: "THM", designation: "Associate Professor"),
    Teacher(acronym: "AIC", name: "Md. Asraful Islam Chowdhury", dept: "THM", designation: "Assistant Professor"),
    Teacher(acronym: "JJJ", name: "Juhora Jamin Juha", dept: "THM", designation: "Assistant Professor"),
    Teacher(acronym: "IS", name: "Iehit Sharmab", dept: "THM", designation: "Assistant Professor"),
    Teacher(acronym: "SS", name: "Shadia Sharmin", dept: "THM", designation: "Lecturer"),
    Teacher(acronym: "AHA", name: "S. M. Ahoshan Habib Arnob", dept: "THM", designation: "Lecturer"),

    // --- English ---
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

    // --- EEE ---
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

    // --- LAW ---
    Teacher(acronym: "AAM", name: "Abdullah Al- Mamun", dept: "Law", designation: "Associate Professor & Head"),
    Teacher(acronym: "MRK", name: "Md. Rezaul Karim", dept: "Law", designation: "Assistant Professor"),
    Teacher(acronym: "SS", name: "Ms. Sabera Sultana", dept: "Law", designation: "Lecturer"),
    Teacher(acronym: "KSI", name: "Khandaker Shariful Islam", dept: "Law", designation: "Lecturer"),
    Teacher(acronym: "MMH", name: "Md. Momin Hossain", dept: "Law", designation: "Lecturer"),
    Teacher(acronym: "MRH", name: "Md. Rajib Hossain", dept: "Law", designation: "Lecturer"),
    Teacher(acronym: "MM", name: "Md. Maraz Miah", dept: "Law", designation: "Lecturer"),
    Teacher(acronym: "HM", name: "Md. Hasan Mahmud", dept: "Law", designation: "Lecturer"),

    // --- Architecture ---
    Teacher(acronym: "TSC", name: "Tanjima Siddika Chandni", dept: "Architecture", designation: "Assistant Professor"),
    Teacher(acronym: "SMA", name: "Syed Mohsin Ali", dept: "Architecture", designation: "Associate Professor & Head"),
    Teacher(acronym: "SA", name: "Salina Akther", dept: "Architecture", designation: "Assistant Professor"),
    Teacher(acronym: "BU", name: "Burhan Uddin", dept: "Architecture", designation: "Lecturer"),
    Teacher(acronym: "AS", name: "Arpan Shil", dept: "Architecture", designation: "Lecturer"),
    Teacher(acronym: "MMH", name: "Shah Mahdi Hasan", dept: "Architecture", designation: "Lecturer"),
    Teacher(acronym: "MM", name: "Mushabbir Muttaki", dept: "Architecture", designation: "Lecturer"),

    // --- Civil ---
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

    // --- CSE ---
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

  // KEY LOGIC: Dynamic filtering based on the passed department
  List<Teacher> get _filteredTeachers {
    return TeacherRepository.allTeachers
        .where((t) => t.dept.toUpperCase() == widget.selectedFaculty.toUpperCase())
        .toList();
  }

  // Helper to build profile rows
  Widget _infoRow(IconData icon, String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(children: [
      Icon(icon, color: Colors.blue),
      const SizedBox(width: 15),
      Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
    ]),
  );

  void _showProfile() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
        padding: const EdgeInsets.all(25),
        child: FutureBuilder<DocumentSnapshot>(
          future: _firestore.collection('users').doc(_auth.currentUser?.uid).get(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
            final data = snapshot.data?.data() as Map<String, dynamic>?;
            return Column(
              children: [
                const CircleAvatar(radius: 50, backgroundColor: Color(0xff0095FF), child: Icon(Icons.person, size: 50, color: Colors.white)),
                const SizedBox(height: 15),
                Text(data?['name'] ?? "User", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text(_auth.currentUser?.email ?? "", style: const TextStyle(color: Colors.grey)),
                const Divider(height: 40),
                _infoRow(Icons.business_outlined, "Dept: ${data?['department'] ?? 'N/A'}"),
                _infoRow(Icons.badge_outlined, "ID: ${data?['universityID'] ?? 'N/A'}"),
                const Spacer(),
                ElevatedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const EditProfileScreen())),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, minimumSize: const Size(double.infinity, 50)),
                  child: const Text("Edit Profile", style: TextStyle(color: Colors.white)),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () async {
                    await _auth.signOut();
                    if (mounted) Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const AuthWrapper()), (route) => false);
                  },
                  child: const Text("Logout", style: TextStyle(color: Colors.red)),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _showTeacherList({bool isBooking = true}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(isBooking ? "Book Appointment" : "Faculty Members", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: _filteredTeachers.isEmpty
                  ? Center(child: Text("No teachers listed for ${widget.selectedFaculty}"))
                  : ListView.builder(
                itemCount: _filteredTeachers.length,
                itemBuilder: (context, index) {
                  final t = _filteredTeachers[index];
                  return ListTile(
                    leading: CircleAvatar(backgroundColor: Colors.blue.shade50, child: Text(t.acronym, style: const TextStyle(fontSize: 12))),
                    title: Text(t.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(t.designation, style: const TextStyle(fontSize: 12)),
                    onTap: () {
                      Navigator.pop(context);
                      isBooking ? _startAppointmentFlow(t) : _showTeacherInfo(t);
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

  void _showTeacherInfo(Teacher teacher) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(teacher.name, textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(teacher.designation, style: const TextStyle(color: Colors.grey)),
            const Divider(),
            _infoRow(Icons.email, teacher.email),
            _infoRow(Icons.phone, teacher.cell),
          ],
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close"))],
      ),
    );
  }

  Future<void> _startAppointmentFlow(Teacher teacher) async {
    final DateTime? date = await showDatePicker(
        context: context,
        initialDate: DateTime.now().add(const Duration(days: 1)),
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 30))
    );
    if (date == null) return;

    final TimeOfDay? time = await showTimePicker(
        context: context,
        initialTime: const TimeOfDay(hour: 10, minute: 0)
    );
    if (time == null) return;

    _saveToFirestore(teacher.name, date, time);
  }

  // --- CONNECTED LOGIC: Saves to Firestore ---
  Future<void> _saveToFirestore(String tName, DateTime date, TimeOfDay time) async {
    try {
      final userDoc = await _firestore.collection('users').doc(_auth.currentUser?.uid).get();
      final studentName = userDoc.data()?['name'] ?? "Unknown Student";

      await _firestore.collection('appointments').add({
        'teacherName': tName,
        'studentName': studentName,
        'studentId': _auth.currentUser?.uid,
        'department': widget.selectedFaculty,
        'date': DateFormat('dd-MM-yyyy').format(date),
        'time': time.format(context),
        'status': 'Pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Request sent to $tName"), backgroundColor: Colors.green)
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red)
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        elevation: 0,
        title: Text("${widget.selectedFaculty} Portal", style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        actions: [IconButton(icon: const Icon(Icons.account_circle, color: Colors.blue, size: 30), onPressed: _showProfile)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildWelcomeCard(),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(child: _buildCard(Icons.people_outline, "Teachers", () => _showTeacherList(isBooking: false))),
                const SizedBox(width: 15),
                Expanded(child: _buildCard(Icons.calendar_month_outlined, "Book", () => _showTeacherList(isBooking: true))),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(30),
    decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xff0095FF), Color(0xff00D4FF)]),
        borderRadius: BorderRadius.circular(24)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text("Dashboard", style: TextStyle(color: Colors.white70)),
      Text("${widget.selectedFaculty} Department", style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
    ]),
  );

  Widget _buildCard(IconData icon, String title, VoidCallback tap) => InkWell(
    onTap: tap,
    child: Container(
      height: 120,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]
      ),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.blue, size: 35),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold))
          ]),
    ),
  );
}