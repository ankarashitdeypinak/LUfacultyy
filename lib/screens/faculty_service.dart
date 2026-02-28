import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as parser;

class FacultyService {
  static const Map<String, String> departments = {
    'CSE': 'https://www.lus.ac.bd/faculty-of-cse/',
    'EEE': 'https://www.lus.ac.bd/faculty-of-eee/',
    'CIVIL': 'https://www.lus.ac.bd/faculty-of-ce/',
    'ARCHITECTURE': 'https://www.lus.ac.bd/faculty-of-arch/',
    'BBA': 'https://www.lus.ac.bd/faculty-of-bba/',
    'THM': 'https://www.lus.ac.bd/faculty-of-thm/',
    'ISLAMIC STUDIES': 'https://www.lus.ac.bd/faculty-of-is/',
    'ENGLISH': 'https://www.lus.ac.bd/faculty-of-eng/',
    'LAW': 'https://www.lus.ac.bd/faculty-of-law/',
  };

  Future<List<Map<String, String>>> fetchFaculty(String url) async {
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        var document = parser.parse(response.body);

        // Expanded selectors to catch different LU website layouts
        var memberElements = document.querySelectorAll('.member-details, .team-item, .staff-member, .elementor-widget-container');

        List<Map<String, String>> facultyList = [];

        for (var element in memberElements) {
          final name = element.querySelector('h3, h4, .name')?.text.trim();
          final designation = element.querySelector('.designation, .position, span')?.text.trim();
          final description = element.querySelector('p, .desc')?.text.trim();

          // Only add if we actually found a name
          if (name != null && name.isNotEmpty && name.length < 100) {
            facultyList.add({
              'name': name,
              'designation': designation ?? 'Faculty Member',
              'description': description ?? 'Faculty member at Leading University.',
              'time': '9:00 AM - 5:00 PM',
              'offDay': 'Friday',
            });
          }
        }

        if (facultyList.isEmpty) return _getEmptyState("No data found on page.");
        return facultyList;
      } else {
        return _getEmptyState("Server returned error ${response.statusCode}");
      }
    } catch (e) {
      return _getEmptyState("Failed to connect to university website.");
    }
  }

  List<Map<String, String>> _getEmptyState(String msg) {
    return [
      {
        'name': 'Data Not Available',
        'designation': msg,
        'description': 'Check your internet connection or the university website status.',
        'time': 'N/A',
        'offDay': 'N/A',
      }
    ];
  }
}