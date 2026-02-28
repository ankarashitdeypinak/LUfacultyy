class TeacherOffDay {
  final String acronym;
  final List<String> offDays; // e.g., ["FRI", "SAT"]
  final int offDaysCount;

  TeacherOffDay({
    required this.acronym,
    required this.offDays,
    required this.offDaysCount,
  });

  // Helper method to check if a specific day is an off-day
  bool isOff(String day) => offDays.contains(day.toUpperCase());
}

class OffDayRepository {
  static List<TeacherOffDay> offDaysList = [
    TeacherOffDay(acronym: "SAB", offDays: ["FRI", "SAT"], offDaysCount: 2),
    TeacherOffDay(acronym: "SKB", offDays: ["FRI", "SAT"], offDaysCount: 2),
    TeacherOffDay(acronym: "EBH", offDays: ["SAT", "SUN"], offDaysCount: 2),
    TeacherOffDay(acronym: "KJH", offDays: ["FRI", "SAT"], offDaysCount: 2),
    TeacherOffDay(acronym: "PRB", offDays: ["SAT", "SUN"], offDaysCount: 2),
    TeacherOffDay(acronym: "AFZ", offDays: ["FRI", "SAT"], offDaysCount: 2),
    TeacherOffDay(acronym: "MJR", offDays: ["FRI", "SAT"], offDaysCount: 2),
    TeacherOffDay(acronym: "JIM", offDays: ["FRI", "SAT"], offDaysCount: 2),
    TeacherOffDay(acronym: "MSR", offDays: ["THU", "FRI"], offDaysCount: 2),
    TeacherOffDay(acronym: "SAZ", offDays: ["THU", "FRI"], offDaysCount: 2),
    TeacherOffDay(acronym: "MNM", offDays: ["THU", "FRI"], offDaysCount: 2),
    TeacherOffDay(acronym: "SPJ", offDays: ["FRI", "SAT"], offDaysCount: 2),
    TeacherOffDay(acronym: "IHA", offDays: ["FRI", "SAT"], offDaysCount: 2),
    TeacherOffDay(acronym: "AMD", offDays: ["THU", "FRI"], offDaysCount: 2),
    TeacherOffDay(acronym: "ABM", offDays: ["THU", "FRI"], offDaysCount: 2),
    TeacherOffDay(acronym: "MNU", offDays: ["FRI", "SAT"], offDaysCount: 2),
    TeacherOffDay(acronym: "MMR", offDays: ["THU", "FRI"], offDaysCount: 2),
    TeacherOffDay(acronym: "SMD", offDays: ["THU", "FRI"], offDaysCount: 2),
    TeacherOffDay(acronym: "SRR", offDays: ["THU", "FRI"], offDaysCount: 2),
    TeacherOffDay(acronym: "ASD", offDays: ["SAT", "SUN"], offDaysCount: 2),
    TeacherOffDay(acronym: "JAC", offDays: ["THU", "FRI"], offDaysCount: 2),
    TeacherOffDay(acronym: "NAC", offDays: ["SUN", "MON"], offDaysCount: 2),
    TeacherOffDay(acronym: "RWA", offDays: ["SUN", "MON"], offDaysCount: 2),
    TeacherOffDay(acronym: "AMH", offDays: ["FRI", "SAT"], offDaysCount: 2),
    TeacherOffDay(acronym: "NIR", offDays: ["THU", "FRI"], offDaysCount: 2),
    TeacherOffDay(acronym: "NJN", offDays: ["SUN", "MON"], offDaysCount: 2),
    TeacherOffDay(acronym: "MHH", offDays: ["SAT", "SUN"], offDaysCount: 2),
    TeacherOffDay(acronym: "SBT", offDays: ["SAT", "SUN"], offDaysCount: 2),
    TeacherOffDay(acronym: "AFR", offDays: ["FRI", "SAT"], offDaysCount: 2),
    TeacherOffDay(acronym: "NDK", offDays: ["SAT"], offDaysCount: 1),
    TeacherOffDay(acronym: "ABD", offDays: ["THU", "FRI"], offDaysCount: 2),
    TeacherOffDay(acronym: "NMC", offDays: ["FRI", "SAT"], offDaysCount: 2),
    TeacherOffDay(acronym: "TNA", offDays: ["MON", "TUE"], offDaysCount: 2),
    TeacherOffDay(acronym: "SHA", offDays: ["SAT", "SUN"], offDaysCount: 2),
    TeacherOffDay(acronym: "AAF", offDays: ["TUE", "WED"], offDaysCount: 3),
    TeacherOffDay(acronym: "SIS", offDays: ["FRI", "SAT"], offDaysCount: 2),
    TeacherOffDay(acronym: "DBR", offDays: ["SUN", "MON"], offDaysCount: 2),
    TeacherOffDay(acronym: "ARP", offDays: ["SUN", "MON"], offDaysCount: 2),
    TeacherOffDay(acronym: "SRS", offDays: ["FRI", "SAT"], offDaysCount: 2),
  ];
}