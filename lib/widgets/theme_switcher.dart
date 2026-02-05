// theme_switcher.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../controllers/theme_controller.dart';

class ThemeSwitcher extends StatelessWidget {
  final ThemeController themeController;

  const ThemeSwitcher({super.key, required this.themeController});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.1)
            : Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: PopupMenuButton<String>(
        icon: Icon(
          isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
          color: isDark ? Colors.white : const Color(0xFF0F172A),
          size: 22.sp,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        offset: Offset(0, 50.h),
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        elevation: 8,
        onSelected: (value) {
          switch (value) {
            case 'system':
              themeController.setThemeMode(ThemeMode.system);
              break;
            case 'light':
              themeController.setThemeMode(ThemeMode.light);
              break;
            case 'dark':
              themeController.setThemeMode(ThemeMode.dark);
              break;
          }
        },
        itemBuilder: (_) => [
          _buildMenuItem('System Theme', Icons.settings_suggest_rounded, 'system', isDark),
          _buildMenuItem('Light Theme', Icons.light_mode_rounded, 'light', isDark),
          _buildMenuItem('Dark Theme', Icons.dark_mode_rounded, 'dark', isDark),
        ],
      ),
    );
  }

  PopupMenuItem<String> _buildMenuItem(
    String label,
    IconData icon,
    String value,
    bool isDark,
  ) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF6366F1).withOpacity(0.1),
                  const Color(0xFF8B5CF6).withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              icon,
              size: 18.sp,
              color: const Color(0xFF6366F1),
            ),
          ),
          SizedBox(width: 12.w),
          Text(
            label,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white : const Color(0xFF0F172A),
            ),
          ),
        ],
      ),
    );
  }
}