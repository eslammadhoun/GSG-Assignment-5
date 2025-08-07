class Student {
  static int _idCounter = 1; // For unique IDs

  final int _id;
  String _name;
  double _grade;
  String? _email;
  String? _address;
  String? _phone;

  // Constructor with required fields
  Student({
    required String name,
    required double grade,
  })  : _name = name,
        _grade = (grade >= 0 && grade <= 100) ? grade : 0,
        _id = _idCounter++;

  // Getters
  int get id => _id;
  String get name => _name;
  double get grade => _grade;
  String? get email => _email;
  String? get address => _address;
  String? get phone => _phone;

  // Setters
  set name(String name) => _name = name;

  set grade(double grade) {
    if (grade >= 0 && grade <= 100) {
      _grade = grade;
    } else {
      print("Grade must be between 0 and 100.");
    }
  }

  set email(String? email) => _email = email;
  set address(String? address) => _address = address;
  set phone(String? phone) => _phone = phone;

  // Check pass/fail
  bool isPassed() => _grade >= 60;

  // toString override
  @override
  String toString() {
    return 'ID: $_id | Name: $_name | Grade: $_grade | '
        'Email: ${_email ?? "N/A"} | Address: ${_address ?? "N/A"} | Phone: ${_phone ?? "N/A"}';
  }
}
