import 'package:flutter/material.dart';

class RoutineScreen extends StatefulWidget {
  const RoutineScreen({super.key});

  @override
  State<RoutineScreen> createState() => _RoutineScreenState();
}

class _RoutineScreenState extends State<RoutineScreen> {
  String selectedDay = "Sunday";
  String selectedBatch = "61";

  // Data structure representing your CSV
  final List<Map<String, dynamic>> routineData = [
    // BATCH 61 - SUNDAY
    {"day": "Sunday", "batch": "61", "sec": "B", "time": "08:50-10:00AM", "course": "CSE-4161 (IHA)", "room": "RAB-304"},
    {"day": "Sunday", "batch": "61", "sec": "B", "time": "10:00-11:10AM", "course": "CSE-4111 (SKB)", "room": "RAB-309"},
    {"day": "Sunday", "batch": "61", "sec": "B", "time": "11:10-12:20PM", "course": "CSE-4112 (SKB)", "room": "ACL-4"},

    {"day": "Sunday", "batch": "61", "sec": "C", "time": "08:50-10:00AM", "course": "CSE-4116 (SMD)", "room": "ACL-2"},
    {"day": "Sunday", "batch": "61", "sec": "C", "time": "12:40-1:50PM", "course": "CSE-4114 (AAF)", "room": "ACL-1"},

    // BATCH 62 - SUNDAY
    {"day": "Sunday", "batch": "62", "sec": "B", "time": "12:40-1:50PM", "course": "CSE-3214 (MSR)", "room": "ACL-3"},
    {"day": "Sunday", "batch": "62", "sec": "B", "time": "1:50-3:00PM", "course": "CSE-3213 (MSR)", "room": "RAB-304"},
    {"day": "Sunday", "batch": "62", "sec": "B", "time": "3:00-4:10PM", "course": "CSE-3231 (NDK)", "room": "RAB-401"},

    {"day": "Sunday", "batch": "62", "sec": "H", "time": "08:50-10:00AM", "course": "CSE-3231 (ZAA)", "room": "RKB-103"},
    {"day": "Sunday", "batch": "62", "sec": "H", "time": "10:00-11:10AM", "course": "CSE-3232 (NDK)", "room": "ACL-4"},

    // BATCH 68 - SUNDAY (Example from your CSV)
    {"day": "Sunday", "batch": "68", "sec": "C", "time": "10:00-11:10AM", "course": "MAT-1151 (KJH)", "room": "RAB-304"},
    {"day": "Sunday", "batch": "68", "sec": "C", "time": "11:10-12:20PM", "course": "GED-1131 (TBR)", "room": "G2"},
  ];

  @override
  Widget build(BuildContext context) {
    // Filter logic
    List<Map<String, dynamic>> filteredList = routineData
        .where((item) => item['day'] == selectedDay && item['batch'] == selectedBatch)
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        title: const Text("Class Routine Spring-2026", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          // Filter Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: Colors.white,
            child: Row(
              children: [
                _buildDropdown("Day", ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday"], selectedDay, (v) {
                  setState(() => selectedDay = v!);
                }),
                const SizedBox(width: 20),
                _buildDropdown("Batch", ["60", "61", "62", "63", "64", "65", "66", "67", "68"], selectedBatch, (v) {
                  setState(() => selectedBatch = v!);
                }),
              ],
            ),
          ),

          // Routine List
          Expanded(
            child: filteredList.isEmpty
                ? const Center(child: Text("No classes scheduled for this selection"))
                : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredList.length,
              itemBuilder: (context, index) {
                final item = filteredList[index];
                return _buildRoutineCard(item);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> items, String value, Function(String?) onChange) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: Container(height: 2, color: const Color(0xff0095FF)),
            items: items.map((String v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
            onChanged: onChange,
          ),
        ],
      ),
    );
  }

  Widget _buildRoutineCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: const Border(left: BorderSide(color: Color(0xff0095FF), width: 5)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        children: [
          // Time Column
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.access_time, size: 16, color: Color(0xff0095FF)),
                Text(item['time'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ),
          ),
          // Course and Info
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['course'], style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: Color(0xFF1F2937))),
                Text("Section: ${item['sec']}", style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          // Room Info
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: const Color(0xff0095FF).withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Text(item['room'], style: const TextStyle(color: Color(0xff0095FF), fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }
}