import 'package:get/get.dart';

import '../views/home_view.dart';
import '../views/result_view.dart';

class AppPages {
  static const initial = Routes.home;

  static final routes = <GetPage<dynamic>>[
    GetPage(
      name: Routes.home,
      page: () => const HomeView(),
    ),
    GetPage(
      name: Routes.result,
      page: () => const ResultView(),
      transition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 350),
    ),
  ];
}

class Routes {
  static const home = '/';
  static const result = '/result';
}
