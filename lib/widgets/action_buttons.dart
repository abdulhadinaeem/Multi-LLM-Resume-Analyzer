// action_buttons.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/resume_controller.dart';
import 'question_field.dart';

class ActionButtons extends StatefulWidget {
  final bool enabled;

  const ActionButtons({super.key, required this.enabled});

  @override
  State<ActionButtons> createState() => _ActionButtonsState();
}

class _ActionButtonsState extends State<ActionButtons> {
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    final qController = Get.find<QuestionFieldController>();
    final resumeController = Get.find<ResumeController>();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Row(
      children: [
        Expanded(
          child: _buildOutlineButton(
            context,
            index: 0,
            label: 'Roast',
            icon: Icons.local_fire_department_rounded,
            color: primaryColor,
            onTap: widget.enabled
                ? () {
                    setState(() => selectedIndex = 0);
                    resumeController.selectMode('roast', qController.controller.text);
                  }
                : null,
            isDark: isDark,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _buildOutlineButton(
            context,
            index: 1,
            label: 'ATS Score',
            icon: Icons.speed_rounded,
            color: primaryColor,
            onTap: widget.enabled
                ? () {
                    setState(() => selectedIndex = 1);
                    resumeController.selectMode('score', qController.controller.text);
                  }
                : null,
            isDark: isDark,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _buildOutlineButton(
            context,
            index: 2,
            label: 'Full Analysis',
            icon: Icons.analytics_rounded,
            color: primaryColor,
            onTap: widget.enabled
                ? () {
                    setState(() => selectedIndex = 2);
                    resumeController.selectMode('full', qController.controller.text);
                  }
                : null,
            isDark: isDark,
          ),
        ),
      ],
    );
  }

  Widget _buildOutlineButton(
    BuildContext context, {
    required int index,
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback? onTap,
    required bool isDark,
  }) {
    final isSelected = selectedIndex == index;
    final borderColor = isSelected ? color : (isDark ? Colors.grey.shade700 : Colors.grey.shade300);

    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: onTap == null ? 0.5 : 1.0,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
          decoration: BoxDecoration(
            border: Border.all(color: borderColor, width: isSelected ? 2 : 1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected ? color : (isDark ? Colors.grey.shade400 : Colors.grey.shade600),
                size: 24.sp,
              ),
              SizedBox(height: 8.h),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected
                      ? color
                      : (isDark ? Colors.grey.shade400 : Colors.grey.shade600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
