import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget{
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundColor: Color(0xFFE2E6FF),
              child: Icon(
                Icons.person,
                size: 50,
                color: Color(0xFF5267DF),
              ),
            ),

            const SizedBox(height: 15),
            const Text(
              'TripMate User',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            _profileOption(Icons.person_outline, 'Personal Information'),
            _profileOption(Icons.favorite_outline, 'Saved Destination'),
            _profileOption(Icons.settings_outlined, 'Settings'),
            _profileOption(Icons.help_outline, 'Help & Support'),
          ],
        ),
      ),
    );
  }

  Widget _profileOption(IconData icon, String title){
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFF5267DF)),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: (){},
    );
  }
}