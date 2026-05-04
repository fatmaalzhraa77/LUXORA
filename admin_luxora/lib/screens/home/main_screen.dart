import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'dashboard_screen.dart';
import '../../core/admin_data_store.dart';
import 'landmarks_admin_screen.dart';
import 'settings_screen.dart';
import 'users_admin_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // Fetch backend data once after login if user is admin.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (context.read<AdminDataStore>().isCurrentUserAdmin) {
        context.read<AdminDataStore>().refreshAll();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAdmin = context.watch<AdminDataStore>().isCurrentUserAdmin;

    if (!isAdmin) {
      return const Scaffold(
        body: SettingsScreen(),
      );
    }

    List<Widget> pages = [
      DashboardScreen(
        onEditUsers: () => setState(() => currentIndex = 1),
        onEditLandmarks: () => setState(() => currentIndex = 2),
      ),
      const UsersAdminScreen(),
      const LandmarksAdminScreen(),
      const SettingsScreen(),
    ];

    List<BottomNavigationBarItem> navItems = const [
      BottomNavigationBarItem(
        icon: Icon(Icons.dashboard_outlined),
        activeIcon: Icon(Icons.dashboard),
        label: 'Dashboard',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.people_outline),
        activeIcon: Icon(Icons.people),
        label: 'Users',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.place_outlined),
        activeIcon: Icon(Icons.place),
        label: 'Landmarks',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.settings_outlined),
        activeIcon: Icon(Icons.settings),
        label: 'Settings',
      ),
    ];

    return Scaffold(
      extendBody: true,
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: theme.colorScheme.primary,
        unselectedItemColor: theme.colorScheme.onSurfaceVariant,
        items: navItems,
      ),
    );
  }
}
