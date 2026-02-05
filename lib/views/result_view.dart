import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/resume_controller.dart';

class ResultView extends StatelessWidget {
  const ResultView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ResumeController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final questionController = TextEditingController();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF0F172A),
                    Color(0xFF020617),
                  ],
                )
              : const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFF9FAFB),
                    Color(0xFFE5E7EB),
                  ],
                ),
        ),
        child: SafeArea(
          child: GetBuilder<ResumeController>(
            builder: (c) {
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Get.back(),
                          icon: const Icon(Icons.arrow_back_rounded),
                          color: isDark ? Colors.white : const Color(0xFF0F172A),
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'AI Analysis',
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : const Color(0xFF0F172A),
                                ),
                              ),
                              Text(
                                'Review insights and ask follow-up questions',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: isDark ? Colors.white60 : Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: c.copyResultToClipboard,
                          icon: const Icon(Icons.copy_all_rounded),
                          color: isDark ? Colors.white : const Color(0xFF0F172A),
                          tooltip: 'Copy all',
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(20.w),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF020617) : Colors.white,
                          borderRadius: BorderRadius.circular(24.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 24,
                              offset: const Offset(0, 8),
                            ),
                          ],
                          border: Border.all(
                            color: isDark
                                ? Colors.white.withOpacity(0.08)
                                : Colors.black.withOpacity(0.05),
                          ),
                        ),
                        child: c.isLoading
                            ? Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const CircularProgressIndicator(),
                                    SizedBox(height: 16.h),
                                    Text(
                                      c.status,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: isDark ? Colors.white70 : Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : Scrollbar(
                                child: SingleChildScrollView(
                                  child: SelectionArea(
                                    child: MarkdownBody(
                                      data: c.result,
                                      styleSheet: MarkdownStyleSheet.fromTheme(
                                        Theme.of(context).copyWith(
                                          textTheme: Theme.of(context).textTheme.copyWith(
                                                bodyMedium: TextStyle(
                                                  fontSize: 14.sp,
                                                  height: 1.6,
                                                  color: isDark
                                                      ? Colors.white.withOpacity(0.95)
                                                      : const Color(0xFF020617),
                                                ),
                                              ),
                                        ),
                                      ).copyWith(
                                        h1: TextStyle(
                                          fontSize: 22.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                        h2: TextStyle(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                        strong: const TextStyle(fontWeight: FontWeight.w700),
                                        p: TextStyle(
                                          fontSize: 14.sp,
                                          height: 1.6,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 20.h),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF020617).withOpacity(0.98)
                          : Colors.white.withOpacity(0.98),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 12,
                          offset: const Offset(0, -4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: questionController,
                            minLines: 1,
                            maxLines: 3,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Ask a follow-up question...',
                              hintStyle: TextStyle(
                                color: isDark ? Colors.white38 : Colors.black38,
                                fontSize: 14.sp,
                              ),
                              filled: true,
                              fillColor: isDark
                                  ? const Color(0xFF020617)
                                  : const Color(0xFFF3F4F6),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 10.h,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.r),
                                borderSide: BorderSide(
                                  color: isDark
                                      ? Colors.white.withOpacity(0.1)
                                      : Colors.black.withOpacity(0.05),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        SizedBox(
                          height: 44.h,
                          child: ElevatedButton.icon(
                            onPressed: c.isLoading
                                ? null
                                : () {
                                    final text = questionController.text.trim();
                                    if (text.isEmpty) return;
                                    c.analyze('full', text);
                                  },
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                            ),
                            icon: const Icon(Icons.send_rounded, size: 18),
                            label: Text(
                              'Ask',
                              style: TextStyle(fontSize: 14.sp),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
