import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F2027),
      appBar: AppBar(
        title: const Text("Profile", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Header
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                "https://i.pravatar.cc/300", // profile pic
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Perez Yeboah",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              "perez@example.com",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 30),

            // Account Info Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: const [
                  _infoRow("Account ID", "USR-102938"),
                  Divider(color: Colors.white24),
                  _infoRow("Phone", "+233 24 123 4567"),
                  Divider(color: Colors.white24),
                  _infoRow("Joined", "Jan 2024"),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Settings
            _settingsTile(Icons.edit, "Edit Profile", () {}),
            _settingsTile(Icons.lock, "Security", () {}),
            _settingsTile(Icons.notifications, "Notifications", () {}),
            _settingsTile(Icons.help, "Help & Support", () {}),
            const SizedBox(height: 30),

            // Logout
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                // TODO: Handle logout
              },
              child: const Text(
                "Logout",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable Info Row Widget
class _infoRow extends StatelessWidget {
  final String label;
  final String value;

  const _infoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 14)),
      ],
    );
  }
}

// Reusable Settings Tile Widget
Widget _settingsTile(IconData icon, String title, VoidCallback onTap) {
  return ListTile(
    leading: Icon(icon, color: Colors.white70),
    title: Text(
      title,
      style: const TextStyle(color: Colors.white, fontSize: 16),
    ),
    trailing: const Icon(
      Icons.arrow_forward_ios,
      color: Colors.white70,
      size: 16,
    ),
    onTap: onTap,
  );
}
