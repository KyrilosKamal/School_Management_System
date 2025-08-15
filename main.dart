import 'dart:io';
import 'Models/Student.dart';
import 'Models/StudentManager.dart';
import 'UI/UserMenu.dart';

void main() {
  StudentManager manager = StudentManager();
  UserMenu menu = UserMenu();
  bool running = true;

  while (running) {
    menu.viewMenuMethod();
    String choice = stdin.readLineSync() ?? "";

    switch (choice) {
      case "1":
        manager.addStudent(readStudentData());
        break;
      case "2":
        manager.viewStudentsDetails();
        break;
      case "3":
        message("Enter Student ID to update:");
        String id = stdin.readLineSync() ?? "";
        if (!manager.updateStudent(id, readStudentData())) {
          message("No student found with this ID.");
        }
        break;
      case "4":
        running = false;
        break;
      default:
        message("Invalid option. Please try again.");
    }
  }
}

void message(String msg) => print(msg);

int? tryParseInt(String? value) {
  try {
    return int.parse(value ?? '');
  } catch (_) {
    return null;
  }
}

Student readStudentData() {
  message("Enter Student Name:");
  String name = stdin.readLineSync() ?? "";

  int? age;
  do {
    message("Enter Student Age:");
    age = tryParseInt(stdin.readLineSync());
    if (age == null) message("Invalid age. Please enter a number.");
  } while (age == null);

  message("Enter Student Grades (comma separated):");
  List<int> grades = [];
  while (grades.isEmpty) {
    String input = stdin.readLineSync() ?? "";
    try {
      grades = input
          .split(',')
          .where((e) => e.trim().isNotEmpty)
          .map((e) => int.parse(e.trim()))
          .toList();
    } catch (_) {
      message("Invalid grades. Please enter numbers separated by commas.");
    }
  }

  return Student(name, age, grades);
}
