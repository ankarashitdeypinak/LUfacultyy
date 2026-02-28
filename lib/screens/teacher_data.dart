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
    required this.cell,
    required this.email,
  });
}

class TeacherRepository {
  static List<Teacher> allTeachers = [
    Teacher(acronym: "SAB", name: "Sabia Akter Bhuiyan", dept: "CSE", designation: "Associate Professor", cell: "1714506159", email: "aktersabia@yahoo.com"),
    Teacher(acronym: "SKB", name: "Dr. Shafkat Kibria", dept: "CSE", designation: "Associate Professor", cell: "1972601050", email: "shafkat@lus.ac.bd"),
    Teacher(acronym: "EBH", name: "Md. Ebrahim Hossain", dept: "CSE", designation: "Associate Professor", cell: "1733688612", email: "ebrahim.cse@lus.ac.bd"),
    Teacher(acronym: "KJH", name: "Kazi Md. Jahid Hasan", dept: "CSE", designation: "Assistant Professor & Head", cell: "1676480060", email: "head_cse@lus.ac.bd"),
    Teacher(acronym: "PRB", name: "Prithwiraj Bhattacharjee", dept: "CSE", designation: "Assistant Professor", cell: "1785043726", email: "prithwiraj_cse@lus.ac.bd"),
    Teacher(acronym: "AFZ", name: "Md. Arifuzzaman", dept: "CSE", designation: "Assistant Professor", cell: "1998740789", email: "arif_cse@lus.ac.bd"),
    Teacher(acronym: "MJR", name: "Md. Jamaner Rahaman", dept: "CSE", designation: "Assistant Professor", cell: "1310817573", email: "jamaner_cse@lus.ac.bd"),
    Teacher(acronym: "JIM", name: "Md. Jehadul Islam Mony", dept: "CSE", designation: "Assistant Professor", cell: "1686749128", email: "mony_cse@lus.ac.bd"),
    Teacher(acronym: "MSR", name: "Mohammad Shoaib Rahman", dept: "CSE", designation: "Lecturer", cell: "1717001333", email: "shoaib_cse@lus.ac.bd"),
    Teacher(acronym: "SAZ", name: "Shahriar Arefin Zummon", dept: "CSE", designation: "Lecturer", cell: "1623573213", email: "shahriar.arefin_cse@lus.ac.bd"),
    Teacher(acronym: "MNM", name: "Monjila Moni", dept: "CSE", designation: "Lecturer", cell: "1773897214", email: "monjila_cse@lus.ac.bd"),
    Teacher(acronym: "SPJ", name: "Soumik Paul Jisun", dept: "CSE", designation: "Lecturer", cell: "01742-332335", email: "soumik_cse@lus.ac.bd"),
    Teacher(acronym: "IHA", name: "Iffat Ara Helal Akhi", dept: "CSE", designation: "Lecturer", cell: "1521335752", email: "iffat_cse@lus.ac.bd"),
    Teacher(acronym: "AMD", name: "Ameya Debnath", dept: "CSE", designation: "Lecturer", cell: "01716-202230", email: "ameya_cse@lus.ac.bd"),
    Teacher(acronym: "ABM", name: "Abdulla Al Mahmud Mugdo", dept: "CSE", designation: "Lecturer", cell: "1752443577", email: "mahmud_cse@lus.ac.bd"),
    Teacher(acronym: "MNU", name: "Md Nesar Uddin Sorkar", dept: "CSE", designation: "Lecturer", cell: "1629665603", email: "nesar_cse@lus.ac.bd"),
    Teacher(acronym: "MMR", name: "Md. Mizanur Rahman", dept: "CSE", designation: "Lecturer", cell: "1977913439", email: "mizan_cse@lus.ac.bd"),
    Teacher(acronym: "SMD", name: "Somapika Das", dept: "CSE", designation: "Lecturer", cell: "1772355879", email: "somapika_cse@lus.ac.bd"),
    Teacher(acronym: "SRR", name: "Md Sadekur Rahman Rani", dept: "CSE", designation: "Lecturer", cell: "1737466765", email: "sadekur_cse@lus.ac.bd"),
    Teacher(acronym: "ASD", name: "Aushtmi Deb", dept: "CSE", designation: "Lecturer", cell: "1785633171", email: "aushtmidev384@gmail.com"),
    Teacher(acronym: "JAC", name: "Md. Jalal Uddin Chowdhury", dept: "CSE", designation: "Lecturer", cell: "1646705394", email: "jalalchy101@gmail.com"),
    Teacher(acronym: "NAC", name: "Naeem Ahsan Chowdhury", dept: "CSE", designation: "Lecturer", cell: "1994900475", email: "naeemahsan_cse@lus.ac.bd"),
    Teacher(acronym: "RWA", name: "Rezwana Afrin", dept: "CSE", designation: "Lecturer", cell: "1797432758", email: "rezwanaridi18@gmail.com"),
    Teacher(acronym: "TSC", name: "Tanjima Siddika Chandni", dept: "ARCH", designation: "Assistant Professor", cell: "01912581499", email: "tanjima.arch@lus.ac.bd"),
    Teacher(acronym: "SMA", name: "Syed Mohsin Ali", dept: "ARCH", designation: "Assistant Professor", cell: "01742824848", email: "mohsin@lus.ac.bd"),
    Teacher(acronym: "MSM", name: "Dr. Mohammad Shahansha Molla", dept: "BBA", designation: "Associate Professor", cell: "01619610017", email: "shahansha@lus.ac.bd"),
    Teacher(acronym: "WA", name: "Ms. Wahida Akther", dept: "BBA", designation: "Assistant Professor", cell: "01819538975", email: "wahidaala@lus.ac.bd"),
    Teacher(acronym: "NI", name: "NAIMUL ISLAM", dept: "CIVIL", designation: "Lecturer", cell: "01774455922", email: "naimulislam_ce@lus.ac.bd"),
    Teacher(acronym: "MI", name: "MOMINUL ISLAM", dept: "CIVIL", designation: "Lecturer", cell: "01788405033", email: "mominul_ce@lus.ac.bd"),
    Teacher(acronym: "SA", name: "Shammi Akter", dept: "ENGLISH", designation: "Assistant Professor", cell: "01674764323", email: "shammiakter@lus.ac.bd"),
    Teacher(acronym: "TS", name: "Touhida Sultana", dept: "ENGLISH", designation: "Assistant Professor", cell: "01748515285", email: "touhida@lus.ac.bd"),
    // ... You can add more from your text list following this pattern
  ];
}