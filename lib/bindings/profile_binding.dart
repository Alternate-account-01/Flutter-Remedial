import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class Profilebinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
