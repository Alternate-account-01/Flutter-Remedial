
import 'package:get/get.dart';
import 'package:group_inshallah/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashscreenController extends GetxController {

@override
  void onInit() {
    super.onInit();
    checkLogin();
  }

checkLogin()async{
  final prefs = await SharedPreferences.getInstance();
  final savedUser = prefs.getString("username");
  await Future.delayed(Duration(seconds: 3));
  if(savedUser != null){
      Get.offAllNamed(AppRoutes.dashboard);
  }else{
      Get.offAllNamed(AppRoutes.login);
  }
}

}