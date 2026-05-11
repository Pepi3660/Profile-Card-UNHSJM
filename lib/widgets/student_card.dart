import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../models/student_model.dart';

class StudentCard extends StatelessWidget {
  const StudentCard({super.key, required this.student});

  final StudentModel student;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth > 380 ? 380.0 : constraints.maxWidth;

        return Center(
          child: SizedBox(
            width: maxWidth,
            child: AspectRatio(
              aspectRatio: 0.63,
              child: Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: AppColors.border),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(.14),
                      blurRadius: 28,
                      offset: const Offset(0, 16),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    const Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      child: _SideBand(),
                    ),

                    Positioned(
                      right: -45,
                      top: 105,
                      child: _Diagonal(color: AppColors.primary, width: 185),
                    ),

                    Positioned(
                      right: -58,
                      top: 205,
                      child: _Diagonal(color: AppColors.secondary, width: 165),
                    ),

                    Padding(
                      padding: const EdgeInsets.fromLTRB(42, 22, 22, 20),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 64,
                            child: Image.asset(
                              'assets/logo.jpg',
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) {
                                return const Text(
                                  'UNHSJM',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 26,
                                    fontWeight: FontWeight.w900,
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 18),

                          Container(
                            width: 145,
                            height: 155,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              border: Border.all(
                                color: AppColors.primary,
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(.08),
                                  blurRadius: 12,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: student.photo != null
                                ? Image.file(student.photo!, fit: BoxFit.cover)
                                : const Icon(
                                    Icons.person_rounded,
                                    size: 82,
                                    color: AppColors.primary,
                                  ),
                          ),

                          const SizedBox(height: 22),

                          Text(
                            student.fullName,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 22,
                              height: 1.05,
                              fontWeight: FontWeight.w900,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            student.career,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.text,
                              fontSize: 14.5,
                              height: 1.15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          const SizedBox(height: 14),

                          Text(
                            student.shift,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppColors.secondary,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),

                          const SizedBox(height: 10),

                          FittedBox(
                            child: RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                  fontSize: 27,
                                  fontWeight: FontWeight.w900,
                                ),
                                children: [
                                  const TextSpan(
                                    text: 'No. ',
                                    style: TextStyle(color: AppColors.primary),
                                  ),
                                  TextSpan(
                                    text: student.carnet,
                                    style: const TextStyle(
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const Spacer(),

                          _Barcode(value: student.carnet),

                          const SizedBox(height: 6),

                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              student.carnet,
                              style: const TextStyle(
                                color: AppColors.text,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Positioned(
                      left: 8,
                      top: 130,
                      bottom: 40,
                      child: RotatedBox(
                        quarterTurns: 3,
                        child: Text(
                          '${student.validity} / ${student.campus}'.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.3,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SideBand extends StatelessWidget {
  const _SideBand();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      color: AppColors.primary,
    );
  }
}

class _Diagonal extends StatelessWidget {
  const _Diagonal({
    required this.color,
    required this.width,
  });

  final Color color;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.72,
      child: Container(
        width: width,
        height: 68,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(9),
        ),
      ),
    );
  }
}

class _Barcode extends StatelessWidget {
  const _Barcode({required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      width: 150,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: List.generate(
          34,
          (index) {
            final width = index % 4 == 0 ? 3.0 : 1.4;

            return Padding(
              padding: const EdgeInsets.only(right: 2),
              child: Container(
                width: width,
                color: AppColors.text,
              ),
            );
          },
        ),
      ),
    );
  }
}