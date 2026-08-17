import 'package:flutter/material.dart';
import 'package:expense_manager_app/core/auth_service.dart';
import 'package:expense_manager_app/repository/widgets/screenheader.dart';
import 'package:expense_manager_app/repository/screens/authentication/loginscreen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final AuthService authService = AuthService();

  Future<void> logout() async {
    try {
      await authService.logout();
      if (!mounted) return;

      Navigator.pushReplacementNamed(context, '/login');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Logout failed: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            ScreenHeader(
              title: "Settings",
              onMenuPressed: () {
                // Handle menu action
              },
            ),
            SizedBox(height: 20),
            // Account Settings Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                "Account",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            SizedBox(height: 12),
            _buildSettingsTile(
              icon: Icons.person,
              title: "Profile",
              subtitle: "View and edit your profile",
              onTap: () {},
            ),
            _buildSettingsTile(
              icon: Icons.security,
              title: "Security",
              subtitle: "Manage your security settings",
              onTap: () {},
            ),
            SizedBox(height: 24),
            // App Settings Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                "App",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            SizedBox(height: 12),
            _buildSettingsTile(
              icon: Icons.notifications,
              title: "Notifications",
              subtitle: "Manage app notifications",
              onTap: () {},
            ),
            _buildSettingsTile(
              icon: Icons.dark_mode,
              title: "Theme",
              subtitle: "Choose app theme",
              onTap: () {},
            ),
            _buildSettingsTile(
              icon: Icons.language,
              title: "Language",
              subtitle: "Select app language",
              onTap: () {},
            ),
            SizedBox(height: 24),
            // About Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                "About",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            SizedBox(height: 12),
            _buildSettingsTile(
              icon: Icons.info,
              title: "About App",
              subtitle: "Version 1.0.0",
              onTap: () {},
            ),
            _buildSettingsTile(
              icon: Icons.help,
              title: "Help & Support",
              subtitle: "Get help or report issues",
              onTap: () {},
            ),
            SizedBox(height: 24),
            // Logout Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: logout,
                child: Text(
                  "Logout",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xFFF5F6F8),
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          leading: Icon(icon, color: Color(0xFF2260FF)),
          title: Text(
            title,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          trailing: Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Colors.black54,
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
