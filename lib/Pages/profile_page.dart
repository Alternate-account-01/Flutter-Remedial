import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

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
                    "https://cdn.discordapp.com/attachments/778499117277118470/1418453397585006735/rafan.png?ex=68ce2d2b&is=68ccdbab&hm=16f895cf3b81876210e4c0d8e81b53c0003df04c4bd876bf85297ff4d6dbb128&",
                  ),
                  backgroundColor: Colors.white,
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
                  color: Colors.grey[700],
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

              const SizedBox(height: 30),


            ],
          ),
        ),
      ),
    );
  }
}
