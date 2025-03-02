import 'package:http/http.dart';

class StudentAttendanceData {
  String name;
  String sOrO;
  String student_id;
  int attendance_id;
  bool isPresent;
  bool isAbsent;
  bool isOnLeave;

  StudentAttendanceData({
    required this.attendance_id,
    required this.name,
    required this.sOrO,
    required this.student_id,
    this.isPresent = false,
    this.isAbsent = false,
    this.isOnLeave = false,
  });
}
