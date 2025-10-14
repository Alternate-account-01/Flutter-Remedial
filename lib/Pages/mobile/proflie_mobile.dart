import 'package:flutter/material.dart';
import 'package:group_inshallah/controllers/auth_controller.dart';
import 'package:group_inshallah/widgets/primary_button.dart';
import 'package:get/get.dart';

class ProflieMobile extends StatelessWidget {

  ProflieMobile({super.key});
  final controller = Get.find<AuthController>();
  

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF6F02AD),
                ),
                child: const CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(
                    "https://static.wikia.nocookie.net/girls-last-tour/images/a/a7/Chito_en_el_manga.png/revision/latest/scale-to-width/360?cb=20181025041631&path-prefix=es",
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Rafan Eka Dinata",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                "11 PPLG 1",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                "Dinata.Rafan@gmail.com",
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF6F02AD),
                ),
                textAlign: TextAlign.center,
              ),
              PrimaryButton(text: "Logout", onPressed: (){
                controller.logout();
              })
            ],
          ),
        ),
      ),
    );
  }
}
