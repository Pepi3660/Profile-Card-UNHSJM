import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_colors.dart';
import '../../viewmodels/student_viewmodel.dart';
import '../credential/credential_view.dart';

class RegisterStudentView extends StatelessWidget {
  const RegisterStudentView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<StudentViewModel>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              Image.asset(
                'assets/logo.jpg',
                height: 78,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 14),

              Text(
                'Registro estudiantil',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.text,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                'Completa tus datos para visualizar tu credencial.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.muted),
              ),

              const SizedBox(height: 18),

              LinearProgressIndicator(
                value: (vm.currentStep + 1) / 3,
                color: AppColors.primary,
                backgroundColor: AppColors.border,
                borderRadius: BorderRadius.circular(20),
              ),

              const SizedBox(height: 18),

              Expanded(
                child: PageView(
                  controller: vm.pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    _PersonalStep(),
                    _AcademicStep(),
                    _InstitutionalStep(),
                  ],
                ),
              ),

              Row(
                children: [
                  if (vm.currentStep > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: vm.previousStep,
                        child: const Text('Atrás'),
                      ),
                    ),
                  if (vm.currentStep > 0) const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      onPressed: () {
                        if (vm.currentStep < 2) {
                          vm.nextStep();
                        } else {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  CredentialView(student: vm.student),
                            ),
                          );
                        }
                      },
                      child: Text(
                        vm.currentStep < 2 ? 'Continuar' : 'Finalizar',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PersonalStep extends StatelessWidget {
  const _PersonalStep();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<StudentViewModel>();

    return _StepCard(
      title: 'Datos personales',
      children: [
        GestureDetector(
          onTap: vm.pickPhoto,
          child: CircleAvatar(
            radius: 52,
            backgroundColor: AppColors.primary.withOpacity(.08),
            backgroundImage: vm.photo != null ? FileImage(vm.photo!) : null,
            child: vm.photo == null
                ? const Icon(
                    Icons.add_a_photo_rounded,
                    size: 32,
                    color: AppColors.primary,
                  )
                : null,
          ),
        ),
        const SizedBox(height: 18),
        _Input(label: 'Nombre completo', controller: vm.fullName),
        _Input(
          label: 'Carnet',
          controller: vm.carnet,
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }
}

class _AcademicStep extends StatelessWidget {
  const _AcademicStep();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<StudentViewModel>();

    return _StepCard(
      title: 'Datos académicos',
      children: [
        _Input(label: 'Universidad', controller: vm.university),
        _Input(label: 'Carrera', controller: vm.career),
        _Input(label: 'Curso', controller: vm.course),
        _Input(label: 'Grupo de clase', controller: vm.group),
      ],
    );
  }
}

class _InstitutionalStep extends StatelessWidget {
  const _InstitutionalStep();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<StudentViewModel>();

    return _StepCard(
      title: 'Datos institucionales',
      children: [
        _Input(label: 'Turno', controller: vm.shift),
        _Input(label: 'Docente', controller: vm.teacher),
        _Input(label: 'Recinto universitario', controller: vm.campus),
        _Input(label: 'Vigencia', controller: vm.validity),
      ],
    );
  }
}

class _StepCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _StepCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(.08),
              blurRadius: 22,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _Input extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;

  const _Input({
    required this.label,
    required this.controller,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    );
  }
}
