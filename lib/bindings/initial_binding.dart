import 'package:get/get.dart';

import '../controllers/resume_controller.dart';
import '../controllers/theme_controller.dart';
import '../services/api_client.dart';
import '../services/resume_service.dart';
import '../services/ai_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiClient>(() => ApiClient());
    Get.lazyPut<ResumeService>(() => ResumeService(Get.find<ApiClient>()));
    Get.lazyPut<AIService>(() => AIService());
    Get.lazyPut<ResumeController>(() => ResumeController(
          Get.find<ResumeService>(),
          Get.find<AIService>(),
        ));
    if (!Get.isRegistered<ThemeController>()) {
      Get.put(ThemeController(), permanent: true);
    }
  }
}
