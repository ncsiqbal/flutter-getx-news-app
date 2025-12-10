import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile"), elevation: 1),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                "https://i.pravatar.cc/300",
              ), // dummy photo
            ),
            SizedBox(height: 16),
            Text(
              "Muhammad Iqbal",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              "iqbal@company.com",
              style: TextStyle(color: Colors.grey[700]),
            ),

            SizedBox(height: 30),

            // MENU LIST
            _buildMenu(Icons.settings, "Account Settings"),
            _buildMenu(Icons.lock, "Change Password"),
            _buildMenu(Icons.info_outline, "About App"),
            _buildMenu(Icons.logout, "Logout", isDanger: true),
          ],
        ),
      ),
    );
  }

  Widget _buildMenu(IconData icon, String title, {bool isDanger = false}) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Icon(icon, color: isDanger ? Colors.red : Colors.blue),
          SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              color: isDanger ? Colors.red : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
