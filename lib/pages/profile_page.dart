import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'Login_page.dart'; // Make sure this is imported for sign out

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('My Account', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        children: [
          // Optional placeholder for user info
          const Center(
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
          ),
          const SizedBox(height: 30),

          // You can add other standard options here later
          const ListTile(
            leading: Icon(Icons.shopping_bag_outlined),
            title: Text('My Orders'),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),

          const Divider(),

          // The Logout Button
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text(
                'Logout',
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)
            ),
            onTap: () async {
              // 1. Actually sign out from Firebase
              await FirebaseAuth.instance.signOut();

              // 2. Clear the navigation stack and go to login

            },
          ),
        ],
      ),
    );
  }
}