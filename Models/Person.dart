class Person {
  String _name;
  int _age;

  Person(this._name, this._age);

  int get age => _age;
  String get name => _name;

  set age(int value) => _age = value;
  set name(String value) => _name = value;

  void displayInfo() {
    print("Name: $_name, Age: $_age");
  }
}
