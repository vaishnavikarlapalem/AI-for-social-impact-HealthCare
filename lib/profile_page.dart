import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.teal,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 16),

            /// Name
            const Text(
              "Vaishnavi",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            /// Email
            const Text(
              "vaishnavi@example.com",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 20),

            /// Phone
            const ListTile(
              leading: Icon(Icons.phone),
              title: Text("9999999999"),
            ),

            const Divider(height: 30),

            // -----------------------------------
            //        MEDICAL INFORMATION
            // -----------------------------------

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Medical Information",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 16),

            _infoTile("Blood Group", "O+"),
            _infoTile("Age", "20"),
            _infoTile("Height", "160 cm"),
            _infoTile("Weight", "55 kg"),
            _infoTile("Allergies", "No known allergies"),
            _infoTile("Medical Conditions", "None"),

            const SizedBox(height: 30),

            /// Logout Button
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  /// Helper Widget
  static Widget _infoTile(String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade200,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 16)),
          Text(value,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

