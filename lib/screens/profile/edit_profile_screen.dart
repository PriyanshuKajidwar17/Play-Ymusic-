import 'package:flutter/material.dart';

class EditProfileScreen extends StatelessWidget {

  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: const [

            TextField(
              decoration:
              InputDecoration(labelText: "Username"),
            ),

            TextField(
              decoration:
              InputDecoration(labelText: "Email"),
            ),

            TextField(
              decoration:
              InputDecoration(labelText: "Phone"),
            ),
          ],
        ),
      ),
    );
  }
}