import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import 'analytics_screen.dart';
import 'dashboard_screen.dart';
import 'menu_screen.dart';
import 'orders_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.navigationShell,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border, width: 0.5)),
        ),
        child: NavigationBar(
          selectedIndex: widget.navigationShell.currentIndex,
          onDestinationSelected: widget.navigationShell.goBranch,
          backgroundColor: AppColors.card,
          indicatorColor: AppColors.primary.withValues(alpha: 0.2),
          height: 70,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.grid_view_outlined, color: AppColors.muted),
              selectedIcon: Icon(Icons.grid_view, color: AppColors.primary),
              label: 'Dashboard',
            ),
            NavigationDestination(
              icon: Badge(
                label: Text('3'),
                child: Icon(Icons.receipt_long_outlined, color: AppColors.muted),
              ),
              selectedIcon: Badge(
                label: Text('3'),
                child: Icon(Icons.receipt_long, color: AppColors.primary),
              ),
              label: 'Orders',
            ),
            NavigationDestination(
              icon: Icon(Icons.restaurant_outlined, color: AppColors.muted),
              selectedIcon: Icon(Icons.restaurant, color: AppColors.primary),
              label: 'Menu',
            ),
            NavigationDestination(
              icon: Icon(Icons.bar_chart_outlined, color: AppColors.muted),
              selectedIcon: Icon(Icons.bar_chart, color: AppColors.primary),
              label: 'Analytics',
            ),
            NavigationDestination(
              icon: Icon(Icons.storefront_outlined, color: AppColors.muted),
              selectedIcon: Icon(Icons.storefront, color: AppColors.primary),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

/// Tab content widgets exported for router
class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});
  @override
  Widget build(BuildContext context) => const DashboardScreen();
}

class OrdersTab extends StatelessWidget {
  const OrdersTab({super.key});
  @override
  Widget build(BuildContext context) => const OrdersScreen();
}

class MenuTab extends StatelessWidget {
  const MenuTab({super.key});
  @override
  Widget build(BuildContext context) => const MenuScreen();
}

class AnalyticsTab extends StatelessWidget {
  const AnalyticsTab({super.key});
  @override
  Widget build(BuildContext context) => const AnalyticsScreen();
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});
  @override
  Widget build(BuildContext context) => const ProfileScreen();
}
