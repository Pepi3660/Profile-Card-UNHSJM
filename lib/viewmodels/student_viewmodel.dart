import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/student_model.dart';

class StudentViewModel extends ChangeNotifier {
  final picker = ImagePicker();

  final pageController = PageController();
  int currentStep = 0;

  File? photo;

  final fullName = TextEditingController();
  final university = TextEditingController(
    text: 'Universidad Nacional Héroes de San José de las Mulas',
  );
  final carnet = TextEditingController();
  final career = TextEditingController();
  final course = TextEditingController();
  final group = TextEditingController();
  final shift = TextEditingController();
  final teacher = TextEditingController();
  final campus = TextEditingController();
  final validity = TextEditingController(text: 'Vigencia 2027');

  Future<void> pickPhoto() async {
    final image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 90,
    );

    if (image == null) return;

    photo = File(image.path);
    notifyListeners();
  }

  void nextStep() {
    if (currentStep < 2) {
      currentStep++;
      pageController.animateToPage(
        currentStep,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
      notifyListeners();
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
      pageController.animateToPage(
        currentStep,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
      notifyListeners();
    }
  }

  StudentModel get student => StudentModel(
        photo: photo,
        fullName: fullName.text.trim(),
        university: university.text.trim(),
        carnet: carnet.text.trim(),
        career: career.text.trim(),
        course: course.text.trim(),
        group: group.text.trim(),
        shift: shift.text.trim(),
        teacher: teacher.text.trim(),
        campus: campus.text.trim(),
        validity: validity.text.trim(),
      );

  @override
  void dispose() {
    pageController.dispose();
    fullName.dispose();
    university.dispose();
    carnet.dispose();
    career.dispose();
    course.dispose();
    group.dispose();
    shift.dispose();
    teacher.dispose();
    campus.dispose();
    validity.dispose();
    super.dispose();
  }
}