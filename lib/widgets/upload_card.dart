// upload_card.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UploadCard extends StatelessWidget {
  final File? pickedFile;
  final String extractedText;
  final bool isDark;
  final bool isLoading;
  final VoidCallback onPickFile;
  final VoidCallback onClearFile;

  const UploadCard({
    super.key,
    required this.pickedFile,
    required this.extractedText,
    required this.isDark,
    required this.isLoading,
    required this.onPickFile,
    required this.onClearFile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          InkWell(
            onTap: isLoading ? null : onPickFile,
            borderRadius: BorderRadius.circular(16.r),
            child: Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [
                          const Color(0xFF6366F1).withOpacity(0.1),
                          const Color(0xFF8B5CF6).withOpacity(0.1),
                        ]
                      : [
                          const Color(0xFF6366F1).withOpacity(0.05),
                          const Color(0xFF8B5CF6).withOpacity(0.05),
                        ],
                ),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: const Color(0xFF6366F1).withOpacity(0.2),
                  width: 2,
                  style: BorderStyle.solid,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF6366F1).withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      pickedFile == null ? Icons.cloud_upload_rounded : Icons.check_circle_rounded,
                      color: Colors.white,
                      size: 32.sp,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    pickedFile == null ? 'Upload PDF Resume' : 'File Uploaded',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : const Color(0xFF0F172A),
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    pickedFile == null
                        ? 'Tap to select a PDF file'
                        : pickedFile!.path.split(Platform.pathSeparator).last,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: isDark ? Colors.white60 : Colors.black54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (pickedFile != null) ...[
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton.icon(
                          onPressed: isLoading ? null : onPickFile,
                          icon: const Icon(Icons.refresh_rounded, size: 16),
                          label: const Text('Change'),
                          style: TextButton.styleFrom(foregroundColor: const Color(0xFF6366F1)),
                        ),
                        SizedBox(width: 4.w),
                        TextButton.icon(
                          onPressed: isLoading ? null : onClearFile,
                          icon: const Icon(Icons.delete_outline_rounded, size: 16),
                          label: const Text('Remove'),
                          style: TextButton.styleFrom(
                            foregroundColor: isDark ? Colors.redAccent.shade100 : Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
