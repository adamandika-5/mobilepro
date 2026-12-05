import 'package:get/get.dart';
import '../bindings/item_binding.dart';
import '../pages/detail_item_page.dart';
import '../pages/home_page.dart';
import '../pages/list_item_page.dart';
import '../pages/pengaturan_page.dart';

class AppRoutes {
  static const String home = '/';
  static const String listItem = '/list-item';
  static const String detailItem = '/detail-item';
  static const String pengaturan = '/pengaturan';

  static final List<GetPage<dynamic>> pages = [
    GetPage(
      name: home,
      page: () => const HomePage(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: listItem,
      page: () => const ListItemPage(),
      binding: ItemBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: detailItem,
      page: () => const DetailItemPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: pengaturan,
      page: () => const PengaturanPage(),
      transition: Transition.fadeIn,
    ),
  ];
}
