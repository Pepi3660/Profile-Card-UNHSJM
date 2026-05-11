import 'dart:io';

class StudentModel {
  final File? photo;
  final String fullName;
  final String university;
  final String carnet;
  final String career;
  final String course;
  final String group;
  final String shift;
  final String teacher;
  final String campus;
  final String validity;

  StudentModel({
    required this.photo,
    required this.fullName,
    required this.university,
    required this.carnet,
    required this.career,
    required this.course,
    required this.group,
    required this.shift,
    required this.teacher,
    required this.campus,
    required this.validity,
  });
}
