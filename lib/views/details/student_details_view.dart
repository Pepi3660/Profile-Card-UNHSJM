import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../models/student_model.dart';


class StudentDetailsView extends StatelessWidget {
  final StudentModel student;

  const StudentDetailsView({
    super.key,
    required this.student,
  });

  @override
  Widget build(BuildContext context) {
    final items = {
      'Nombre': student.fullName,
      'Universidad': student.university,
      'Carnet': student.carnet,
      'Carrera': student.career,
      'Curso': student.course,
      'Grupo': student.group,
      'Turno': student.shift,
      'Docente': student.teacher,
      'Recinto': student.campus,
      'Vigencia': student.validity,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Datos generales',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.text,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: items.entries.map((entry) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.key,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  entry.value,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}