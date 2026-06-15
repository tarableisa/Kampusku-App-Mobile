import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/student.dart';

class StudentService {
  static const String _key = 'students_data';

  static Future<List<Student>> loadStudents() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? studentsJson = prefs.getString(_key);

    if (studentsJson != null) {
      final List<dynamic> studentsList = json.decode(studentsJson);
      return studentsList.map((json) => Student.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  static Future<void> saveStudents(List<Student> students) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> studentsList = students
        .map((student) => student.toJson())
        .toList();

    await prefs.setString(_key, json.encode(studentsList));
  }

  static Future<void> addStudent(Student student) async {
    final List<Student> students = await loadStudents();
    students.add(student);
    await saveStudents(students);
  }

  static Future<void> updateStudent(Student updatedStudent) async {
    final List<Student> students = await loadStudents();
    final int index = students.indexWhere((s) => s.id == updatedStudent.id);
    if (index != -1) {
      students[index] = updatedStudent;
      await saveStudents(students);
    }
  }

  static Future<void> deleteStudent(int id) async {
    final List<Student> students = await loadStudents();
    students.removeWhere((s) => s.id == id);
    await saveStudents(students);
  }

  static Future<int> getNextId() async {
    final List<Student> students = await loadStudents();
    if (students.isEmpty) return 1;
    return students.map((s) => s.id).reduce((a, b) => a > b ? a : b) + 1;
  }
}
