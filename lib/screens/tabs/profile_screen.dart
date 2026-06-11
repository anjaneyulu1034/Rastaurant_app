import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/foodeez_logo.dart';
import '../../data/demo_data.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _acceptOrders = true;
  bool _notifs = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _header(context)),
          SliverToBoxAdapter(child: _quickActions(context)),
          SliverToBoxAdapter(
            child: SectionCard(
              title: 'SETTINGS',
              children: [
                SettingsRow(
                  icon: Icons.power_settings_new_outlined,
                  label: 'Accept Orders',
                  color: AppColors.green,
                  toggleValue: _acceptOrders,
                  onToggle: (v) => setState(() => _acceptOrders = v),
                ),
                SettingsRow(
                  icon: Icons.notifications_outlined,
                  label: 'Order Notifications',
                  toggleValue: _notifs,
                  onToggle: (v) => setState(() => _notifs = v),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: SectionCard(
              title: 'RESTAURANT',
              children: [
                SettingsRow(icon: Icons.storefront_outlined, label: 'Restaurant Profile', onTap: () => context.push('/restaurant-profile')),
                SettingsRow(icon: Icons.restaurant_outlined, label: 'Menu Manager', onTap: () => context.push('/menu-manager')),
                SettingsRow(icon: Icons.schedule_outlined, label: 'Opening Hours', onTap: () => context.push('/timing')),
                SettingsRow(icon: Icons.my_location_outlined, label: 'Delivery Radius', value: '5 km', onTap: () => context.push('/delivery-radius')),
                SettingsRow(icon: Icons.local_offer_outlined, label: 'Offers & Promotions', onTap: () => context.push('/offers')),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: SectionCard(
              title: 'FINANCE',
              children: [
                SettingsRow(icon: Icons.payments_outlined, label: 'Earnings & Payouts', onTap: () => context.push('/earnings')),
                SettingsRow(icon: Icons.account_balance_outlined, label: 'Bank Details', onTap: () => context.push('/bank-details')),
                SettingsRow(icon: Icons.receipt_long_outlined, label: 'Order History', onTap: () => context.push('/order-history')),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: SectionCard(
              title: 'SUPPORT',
              children: [
                SettingsRow(icon: Icons.help_outline, label: 'Help & Support', onTap: () => context.push('/support')),
                SettingsRow(icon: Icons.star_outline, label: 'Customer Reviews', onTap: () => context.push('/reviews')),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: SectionCard(
              title: 'ACCOUNT',
              children: [
                SettingsRow(
                  icon: Icons.logout,
                  label: 'Sign Out',
                  danger: true,
                  onTap: () => context.go('/login'),
                ),
              ],
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Column(
                children: [
                  FooDeeZLogo(size: 32, showBorder: false),
                  SizedBox(height: 6),
                  Text('FooDeeZ Restaurant', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.muted)),
                  Text('v1.0.0  ·  Partner App', style: TextStyle(fontSize: 11, color: Color(0xFF333333))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(18, MediaQuery.paddingOf(context).top + 16, 18, 24),
      decoration: const BoxDecoration(
        color: AppColors.headerBg,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const FooDeeZLogo(size: 42, showBorder: false),
              IconButton(
                onPressed: () => context.push('/restaurant-profile'),
                icon: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Color(0x18FFFFFF)),
                  ),
                  child: const Icon(Icons.settings_outlined, size: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.5), width: 3),
                ),
                alignment: Alignment.center,
                child: const Text('B', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.darkText)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(restaurantName, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.text)),
                    Text(restaurantLocation, style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.green.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.green.withValues(alpha: 0.5)),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(radius: 3, backgroundColor: AppColors.green),
                          SizedBox(width: 6),
                          Text('Open · Accepting orders', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.green)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(
              color: const Color(0x08FFFFFF),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                _stat('2,841', 'Total Orders'),
                _stat('4.5 ★', 'Rating'),
                _stat('Rs.2.18L', 'This Month'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(
          border: Border(right: BorderSide(color: Color(0x14FFFFFF))),
        ),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.primary)),
            Text(label, style: const TextStyle(fontSize: 10, color: AppColors.sub)),
          ],
        ),
      ),
    );
  }

  Widget _quickActions(BuildContext context) {
    final items = [
      (Icons.schedule_outlined, 'Set Hours', '/timing'),
      (Icons.payments_outlined, 'Earnings', '/earnings'),
      (Icons.star_outline, 'Reviews', '/reviews'),
      (Icons.local_offer_outlined, 'Offers', '/offers'),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      child: Row(
        children: items.map((item) {
          return Expanded(
            child: GestureDetector(
              onTap: () => context.push(item.$3),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(item.$1, color: AppColors.primary),
                    ),
                    const SizedBox(height: 7),
                    Text(item.$2, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.text)),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
