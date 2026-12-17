import 'package:get/get.dart';

import '../bindings/list_item_binding.dart';
import '../views/detail_item_view.dart';
import '../views/home_view.dart';
import '../views/list_item_view.dart';
import '../views/settings_view.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 400),
    ),
    GetPage(
      name: AppRoutes.list,
      page: () => const ListItemView(),
      binding: ListItemBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.detail,
      page: () => const DetailItemView(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsView(),
      transition: Transition.downToUp,
    ),
  ];
}
