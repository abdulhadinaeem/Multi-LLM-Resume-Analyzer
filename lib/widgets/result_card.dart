// result_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

class ResultCard extends StatelessWidget {
  final String result;
  final VoidCallback onCopy;

  const ResultCard({
    super.key,
    required this.result,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF10B981), Color(0xFF059669)],
                ),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.check_circle_rounded,
                color: Colors.white,
                size: 20.sp,
              ),
            ),
            SizedBox(width: 10.w),
            Text(
              'Analysis Result',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : const Color(0xFF0F172A),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E293B) : Colors.white,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: isDark
                  ? Colors.white.withOpacity(0.1)
                  : Colors.black.withOpacity(0.05),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: onCopy,
                    borderRadius: BorderRadius.circular(12.r),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF6366F1).withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.copy_rounded,
                            color: Colors.white,
                            size: 16.sp,
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            'Copy',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              MarkdownBody(
                data: result,
                selectable: true,
                styleSheet: MarkdownStyleSheet(
                  p: TextStyle(
                    fontSize: 14.sp,
                    height: 1.7,
                    color: isDark ? Colors.white.withOpacity(0.9) : Colors.black87,
                  ),
                  h1: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    height: 1.5,
                    color: isDark ? Colors.white : const Color(0xFF0F172A),
                  ),
                  h2: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    height: 1.5,
                    color: isDark ? Colors.white : const Color(0xFF0F172A),
                  ),
                  h3: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    height: 1.5,
                    color: isDark ? Colors.white : const Color(0xFF0F172A),
                  ),
                  strong: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : const Color(0xFF0F172A),
                  ),
                  em: TextStyle(
                    fontStyle: FontStyle.italic,
                    color: isDark ? Colors.white.withOpacity(0.9) : Colors.black87,
                  ),
                  listBullet: TextStyle(
                    fontSize: 14.sp,
                    color: isDark ? Colors.white.withOpacity(0.9) : Colors.black87,
                  ),
                  code: TextStyle(
                    fontSize: 13.sp,
                    fontFamily: 'monospace',
                    backgroundColor: isDark 
                        ? Colors.white.withOpacity(0.1) 
                        : Colors.grey.shade200,
                    color: isDark ? const Color(0xFF10B981) : const Color(0xFF059669),
                  ),
                  codeblockDecoration: BoxDecoration(
                    color: isDark 
                        ? Colors.white.withOpacity(0.05) 
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  blockquote: TextStyle(
                    fontSize: 14.sp,
                    fontStyle: FontStyle.italic,
                    color: isDark ? Colors.white.withOpacity(0.7) : Colors.black54,
                  ),
                  blockquoteDecoration: BoxDecoration(
                    border: Border(
                      left: BorderSide(
                        color: isDark ? Colors.white.withOpacity(0.3) : Colors.grey.shade400,
                        width: 4,
                      ),
                    ),
                  ),
                  blockSpacing: 12.h,
                  listIndent: 20.w,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}