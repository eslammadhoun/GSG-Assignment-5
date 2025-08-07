import 'student.dart';

// Function to search students by grade
List<Student> searchStudents(
    List<Student> students, double grade, bool greaterThan) {
  return students
      .where((s) => greaterThan ? s.grade > grade : s.grade < grade)
      .toList();
}

void main() {
  // List of students
  List<Student> students = [
    Student(name: 'Ali', grade: 85),
    Student(name: 'Sara', grade: 58),
    Student(name: 'John', grade: 72),
  ];

  // Update optional properties
  students[0].email = 'ali@example.com';
  students[0].address = 'Gaza City';
  students[1].phone = '1234567890';
  students[1].email = 'sara@example.com';
  students[2].email = 'john@example.com';
  students[2].address = 'New York';

  print('\nAll Students:');
  students.forEach((student) => print(student));

  // Search students with grade > 60
  double searchGrade = 60;
  bool greaterThan = true;
  List<Student> passedStudents = searchStudents(students, searchGrade, greaterThan);

  print('\nStudents with grade > $searchGrade:');
  passedStudents.forEach((student) => print(student));

  // Update one optional property after creation
  students[1].address = 'Ramallah';
  print('\nUpdated student info (Sara):');
  print(students[1]);

  // Sort students by grade descending
  students.sort((a, b) => b.grade.compareTo(a.grade));
  print('\nStudents sorted by grade (descending):');
  students.forEach((student) => print(student));

  // Print passed students using isPassed()
  print('\nStudents who passed:');
  for (var student in students) {
    if (student.isPassed()) {
      print('${student.name} (ID: ${student.id}) passed');
    }
  }
}
