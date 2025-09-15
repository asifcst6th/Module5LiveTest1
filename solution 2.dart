class Student {
  String name;
  int roll;

  // Constructor
  Student(this.name, this.roll);

  // Method to display student info
  void displayInfo() {
    print("Student Name: $name");
    print("Roll Number: $roll");
  }
}

class Person {
  String name;

  Person(this.name);
}

class Teacher extends Person {
  String subject;

  Teacher(String name, this.subject) : super(name);

  void displayTeacherInfo() {
    print("Teacher Name: $name");
    print("Subject: $subject");
  }
}

abstract class Shape {
  double _area = 0;

  // Abstract method
  void area();

  // Setter
  set setArea(double value) {
    _area = value;
  }

  // Getter
  double get getArea => _area;
}

class Circle extends Shape {
  double radius;

  Circle(this.radius);

  @override
  void area() {
    double calculatedArea = 3.1416 * radius * radius;
    setArea = calculatedArea;
  }
}

void main() {
  // ---- Test Problem 1 ----
  print("----- Problem 1 -----");
  Student s1 = Student("Rahim", 101);
  s1.displayInfo();

  // ---- Test Problem 2 ----
  print("\n----- Problem 2 -----");
  Teacher t1 = Teacher("Karim Sir", "Mathematics");
  t1.displayTeacherInfo();

  // ---- Test Problem 3 ----
  print("\n----- Problem 3 -----");
  Circle c1 = Circle(5);
  c1.area();
  print("Circle Area: ${c1.getArea}");
}
