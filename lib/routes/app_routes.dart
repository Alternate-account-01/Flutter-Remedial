import 'package:group_inshallah/Pages/dashboard_page.dart';
import 'package:group_inshallah/routes/routes.dart';

import '../pages/login_page.dart';

import 'package:get/get.dart';
import '../bindings/auth_binding.dart';


class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => LoginPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => DashboardPage(),
      binding: AuthBinding(),
    ),
  ];

  static var initialBinding;
}
