import 'dart:core';

enum Skill { FLUTTER, DART, OTHER }

class Address {
  final String _street;
  final String _city;
  final int _zipCode;

  Address(this._street, this._city, this._zipCode);

  void addressDetail() {
    print('Street: $_street, City: $_city, ZipCode: $_zipCode');
  }
}

class Employee {
  final String _name;
  final double _baseSalary;
  final Skill _skill;
  final int _yearOfExperience;
  Address _address;

  //Employee({ required this.name,required this.baseSalary,required this.skill, this.yearOfExperience = 0,required this.address});
  Employee({
    required name,
    required baseSalary,
    required skill,
    int yearOfExperience = 0,
    required address,
  }) : _name = name,
       _baseSalary = baseSalary,
       _skill = skill,
       _yearOfExperience = yearOfExperience,
       _address = address;
  Employee.mobileDeveloper(String name, Address address, int yearOfExperience)
    : _name = name,
      _address = address,
      _yearOfExperience = yearOfExperience,
      _baseSalary = 40000,
      _skill = Skill.FLUTTER;

  void printDetails() {
    print(
      'Employee: $_name, Base Salary: \$${_baseSalary}, Skills: ${_skill.name}, Year of Experience: $_yearOfExperience',
    );
    _address.addressDetail();
  }

  String get name => _name;
  double get baseSalary => _baseSalary;
  Enum get skill => _skill;
  int get yearOfExperience => _yearOfExperience;
  Address get address => _address;

  void totalSalary() {
    double finalSalary = 0;
    if (_skill == Skill.FLUTTER) {
      finalSalary = _baseSalary + (_yearOfExperience * 2000) + 5000;
    } else if (_skill == Skill.DART) {
      finalSalary = _baseSalary + (_yearOfExperience * 2000) + 3000;
    } else {
      finalSalary = _baseSalary + (_yearOfExperience * 2000) + 1000;
    }

    print('total salary is $finalSalary');
  }
}

void main() {
  //var emp1 = Employee(_name: 'Sokea', baseSalary:40000 ,skill: Skill.DART, yearOfExperience: 5, address: Address('12345', 'Phnom Penh', 2345));
  final emp1 = Employee(
    name: 'Sokea',
    baseSalary: 40000.00,
    skill: Skill.FLUTTER,
    yearOfExperience: 10,
    address: Address('12345', 'Phnom Penh', 123),
  );
  //emp1.printDetails();
  print("name: ${emp1.name}");

  print('skill : ${emp1.skill.name}');

  emp1.totalSalary();

  //emp1.printDetails();

  //var emp2 = Employee(_name: 'Ronan',baseSalary:  45000,skill: Skill.FLUTTER, address: Address('abc', 'Kings landing', 67));
  //emp2.printDetails();
}
