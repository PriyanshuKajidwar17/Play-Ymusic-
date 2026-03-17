import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final user = Provider.of<UserProvider>(context).user;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),

      body: Column(
        children: [

          const SizedBox(height: 30),

          CircleAvatar(
            radius: 50,
            backgroundImage:
            user.profileImage.isEmpty
                ? null
                : NetworkImage(user.profileImage),
          ),

          const SizedBox(height: 10),

          Text(user.username,
              style: const TextStyle(fontSize: 20)),

          Text(user.email),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                  const EditProfileScreen(),
                ),
              );

            },
            child: const Text("Edit Profile"),
          )
        ],
      ),
    );
  }
}