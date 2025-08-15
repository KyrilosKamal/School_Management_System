import 'Person.dart';

class Student extends Person {
  String id;
  List<int> _grades;

  Student(String name, int age, List<int> grades)
  //1755247063460
      : id = DateTime.now().millisecondsSinceEpoch.toString(),
        _grades = grades,
        super(name, age);

  List<int> get grades => _grades;
  set grades(List<int> value) => _grades = value;

  @override
  void displayInfo() {
    super.displayInfo();
    print("ID: $id");
    print("Grades: ${_grades.join(', ')}");
  }
}
