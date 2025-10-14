import 'package:group_inshallah/Pages/add_todo_page.dart';
import 'package:group_inshallah/Pages/dashboard_page.dart';
import 'package:group_inshallah/Pages/history_page.dart';
import 'package:group_inshallah/Pages/home_page.dart';
import 'package:group_inshallah/Pages/profile_page.dart';
import 'package:group_inshallah/Pages/spashscreen_page.dart';



import 'package:group_inshallah/routes/routes.dart';
import '../pages/login_page.dart';
import 'package:get/get.dart';
import '../bindings/auth_binding.dart';
import '../bindings/home_binding.dart';
import '../bindings/nav_binding.dart';
import '../bindings/spashscreen_binding.dart';
import '../bindings/profile_binding.dart';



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
      binding: NavBinding(),
    ),
    GetPage(
      name: AppRoutes.addTodo,
      page: () => AddTodoPage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.history,
      page: () => HistoryPage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => ProfilePage(),
      binding: Profilebinding(),
    ),
    GetPage(
      name: AppRoutes.splashscreen,
      page: () => SplashscreenPage(),
      binding: SplashscreenBinding(),
    ),
  ];
}
