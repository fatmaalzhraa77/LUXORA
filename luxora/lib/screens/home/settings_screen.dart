import 'package:flutter/material.dart';
import 'package:luxora/screens/home/favorite_list_screen.dart';
import 'package:provider/provider.dart';

import '../../widgets/app_background.dart';
import '../../core/app_colors.dart';
import '../auth/login_screen.dart';
import '../profile/profile_screen.dart';
import 'languages_screen.dart';

import '../../core/theme_provider.dart';
import '../../services/auth_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await const AuthService().logout();
    } catch (_) {
      // Always continue to login screen even if backend logout fails.
    }

    if (!context.mounted) return;
    messenger.showSnackBar(
      const SnackBar(content: Text('Logged out')),
    );
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return AppBackground(
      overlayColor: Theme.of(context).brightness == Brightness.dark
          ? Colors.black.withValues(alpha: 0.6)
          : Colors.white.withValues(alpha: 0.6),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Text(
                "Settings",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 30),

              const CircleAvatar(
                radius: 40,
                backgroundColor: AppColors.primary,
                child: Icon(
                  Icons.person,
                  color: Colors.white,
                  size: 40,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Lucas Scott",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Text(
                "@lucasscott3",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 40),

              /// ❤️ Favourite List
              _item(
                Icons.favorite_border,
                "Favourite List",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FavoriteListScreen(),
                    ),
                  );
                },
              ),

              /// 🌍 Language
              _item(
                Icons.language,
                "Language",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LanguagesScreen(),
                    ),
                  );
                },
              ),

              /// 👤 Profile
              _item(
                Icons.person_outline,
                "Profile",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  );
                },
              ),

              /// 🌙 Dark Mode
              ListTile(
                leading: const Icon(
                  Icons.dark_mode_outlined,
                  color: AppColors.primary,
                ),
                title: const Text("Appearance"),
                trailing: Switch(
                  value: themeProvider.themeMode == ThemeMode.dark,
                  onChanged: (value) {
                    themeProvider.setThemeMode(
                      value ? ThemeMode.dark : ThemeMode.light,
                    );
                  },
                ),
              ),

              /// 🚪 Logout
              _item(
                Icons.logout,
                "Log out",
                onTap: () => _logout(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _item(
    IconData icon,
    String title, {
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}