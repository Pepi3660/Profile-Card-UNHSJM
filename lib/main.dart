import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/app_colors.dart';
import 'viewmodels/student_viewmodel.dart';
import 'views/register/register_student_view.dart';

void main() {
  runApp(const UnhsjmApp());
}

class UnhsjmApp extends StatelessWidget {
  const UnhsjmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => StudentViewModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'UNHSJM',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: AppColors.background,
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        ),
        home: const RegisterStudentView(),
      ),
    );
  }
}