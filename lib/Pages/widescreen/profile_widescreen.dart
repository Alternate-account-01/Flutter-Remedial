import 'package:flutter/material.dart';
import 'package:group_inshallah/controllers/auth_controller.dart';
import 'package:group_inshallah/widgets/primary_button.dart';
import 'package:get/get.dart';

class ProfileWide extends StatelessWidget {
  ProfileWide({super.key});

  final controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF6F02AD),
                ),
                child: const CircleAvatar(
                  radius: 70,
                  backgroundImage: NetworkImage(
                    "https://static.wikia.nocookie.net/girls-last-tour/images/a/a7/Chito_en_el_manga.png/revision/latest/scale-to-width/360?cb=20181025041631&path-prefix=es",
                  ),
                ),
              ),

              const SizedBox(width: 40),


              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Rafan Eka Dinata",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "11 PPLG 1",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Dinata.Rafan@gmail.com",
                      style: TextStyle(
                        fontSize: 18,
                        color: Color(0xFF6F02AD),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: 180,
                      child: PrimaryButton(
                        text: "Logout",
                        onPressed: () {
                          controller.logout();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
