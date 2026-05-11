import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../models/student_model.dart';
import '../../widgets/student_card.dart';
import '../details/student_details_view.dart';

class CredentialView extends StatelessWidget {
  final StudentModel student;

  const CredentialView({
    super.key,
    required this.student,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Mi credencial',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.text,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: StudentCard(student: student),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StudentDetailsView(student: student),
                      ),
                    );
                  },
                  icon: const Icon(Icons.info_outline_rounded),
                  label: const Text('Ver datos generales'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}