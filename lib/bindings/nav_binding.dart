import 'package:get/get.dart';
import 'package:group_inshallah/controllers/auth_controller.dart';
import '../controllers/nav_controller.dart';
import '../controllers/home_controller.dart';

class NavBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NavController>(() => NavController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
