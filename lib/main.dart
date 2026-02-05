import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'bindings/initial_binding.dart';
import 'controllers/theme_controller.dart';
import 'routes/app_pages.dart';
import 'themes/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final themeController = Get.put(ThemeController(), permanent: true);
  await themeController.loadThemeMode();

  runApp(const ResumeRoasterApp());
}

class ResumeRoasterApp extends StatelessWidget {
  const ResumeRoasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (context, child) {
        return GetBuilder<ThemeController>(
          builder: (themeController) {
            return GetMaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Resume Roaster',
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: themeController.themeMode,
              initialBinding: InitialBinding(),
              initialRoute: AppPages.initial,
              getPages: AppPages.routes,
            );
          },
        );
      },
    );
  }
}
