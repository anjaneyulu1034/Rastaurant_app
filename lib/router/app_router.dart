import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/auth/login_screen.dart';
import '../screens/auth/otp_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/setup_profile_screen.dart';
import '../screens/auth/splash_screen.dart';
import '../screens/finance/bank_details_screen.dart';
import '../screens/finance/earnings_screen.dart';
import '../screens/menu/add_item_screen.dart';
import '../screens/menu/categories_screen.dart';
import '../screens/menu/edit_item_screen.dart';
import '../screens/menu/menu_manager_screen.dart';
import '../screens/orders/active_orders_screen.dart';
import '../screens/orders/order_detail_screen.dart';
import '../screens/orders/order_history_screen.dart';
import '../screens/settings/delivery_radius_screen.dart';
import '../screens/settings/notifications_screen.dart';
import '../screens/settings/offers_screen.dart';
import '../screens/settings/restaurant_profile_screen.dart';
import '../screens/settings/reviews_screen.dart';
import '../screens/settings/support_screen.dart';
import '../screens/settings/timing_screen.dart';
import '../screens/tabs/main_shell.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, __) => const SplashScreen()),
    GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
    GoRoute(
      path: '/otp',
      builder: (_, state) => OtpScreen(phone: state.uri.queryParameters['phone'] ?? ''),
    ),
    GoRoute(path: '/register', builder: (_, __) => const RegisterScreen()),
    GoRoute(path: '/setup-profile', builder: (_, __) => const SetupProfileScreen()),
    StatefulShellRoute.indexedStack(
      builder: (_, __, navigationShell) => MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [GoRoute(path: '/home', builder: (_, __) => const DashboardTab())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/orders-tab', builder: (_, __) => const OrdersTab())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/menu-tab', builder: (_, __) => const MenuTab())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/analytics', builder: (_, __) => const AnalyticsTab())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/profile', builder: (_, __) => const ProfileTab())],
        ),
      ],
    ),
    GoRoute(path: '/order-detail', builder: (_, __) => const OrderDetailScreen()),
    GoRoute(path: '/order-history', builder: (_, __) => const OrderHistoryScreen()),
    GoRoute(path: '/active-orders', builder: (_, __) => const ActiveOrdersScreen()),
    GoRoute(path: '/menu-manager', builder: (_, __) => const MenuManagerScreen()),
    GoRoute(path: '/add-item', builder: (_, __) => const AddItemScreen()),
    GoRoute(
      path: '/edit-item',
      builder: (_, state) => EditItemScreen(itemId: state.uri.queryParameters['id']),
    ),
    GoRoute(path: '/categories', builder: (_, __) => const CategoriesScreen()),
    GoRoute(path: '/earnings', builder: (_, __) => const EarningsScreen()),
    GoRoute(path: '/bank-details', builder: (_, __) => const BankDetailsScreen()),
    GoRoute(path: '/restaurant-profile', builder: (_, __) => const RestaurantProfileScreen()),
    GoRoute(path: '/timing', builder: (_, __) => const TimingScreen()),
    GoRoute(path: '/delivery-radius', builder: (_, __) => const DeliveryRadiusScreen()),
    GoRoute(path: '/notifications', builder: (_, __) => const NotificationsScreen()),
    GoRoute(path: '/support', builder: (_, __) => const SupportScreen()),
    GoRoute(path: '/offers', builder: (_, __) => const OffersScreen()),
    GoRoute(path: '/reviews', builder: (_, __) => const ReviewsScreen()),
  ],
);
