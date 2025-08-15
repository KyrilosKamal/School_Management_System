import 'Student.dart';

class StudentManager {
  List<Student> students = [];

  void addStudent(Student student) {
    students.add(student);
    print("✅ Student '${student.name}' added successfully with ID: ${student.id}");
  }

  void viewStudentsDetails() {
    if (students.isEmpty) {
      print("⚠ No students found.");
      return;
    }
    for (var student in students) {
      print("\n-----------------");
      student.displayInfo();
      print("-----------------");
    }
  }

  bool updateStudent(String id, Student updatedStudent) {
    for (int i = 0; i < students.length; i++) {
      if (students[i].id == id) {
        updatedStudent.id = students[i].id; // keep same ID
        students[i] = updatedStudent;
        print("✅ Student updated successfully.");
        return true;
      }
    }
    return false;
  }
}
