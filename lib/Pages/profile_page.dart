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
                    "https://media.discordapp.net/attachments/1417108311622549535/1417108534830563448/WhatsApp_Image_2025-08-30_at_11.22.05_0957ef8f.jpg?ex=68d32beb&is=68d1da6b&hm=7bdab9934a6b69967cfe944c909e57d6c7a042bf2854cef30e135a863a6ea63c&=&format=webp",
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
