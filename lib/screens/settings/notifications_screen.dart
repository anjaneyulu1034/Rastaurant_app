import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _newOrders = true;
  bool _orderUpdates = true;
  bool _settlements = true;
  bool _promotions = false;
  bool _sound = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenBackHeader(title: 'Notifications'),
            Expanded(
              child: ListView(
                children: [
                  SectionCard(
                    title: 'ORDER ALERTS',
                    children: [
                      SettingsRow(icon: Icons.notifications_active_outlined, label: 'New Order Alerts', toggleValue: _newOrders, onToggle: (v) => setState(() => _newOrders = v)),
                      SettingsRow(icon: Icons.update_outlined, label: 'Order Status Updates', toggleValue: _orderUpdates, onToggle: (v) => setState(() => _orderUpdates = v)),
                      SettingsRow(icon: Icons.volume_up_outlined, label: 'Sound on New Order', toggleValue: _sound, onToggle: (v) => setState(() => _sound = v)),
                    ],
                  ),
                  SectionCard(
                    title: 'FINANCE',
                    children: [
                      SettingsRow(icon: Icons.payments_outlined, label: 'Settlement Notifications', toggleValue: _settlements, onToggle: (v) => setState(() => _settlements = v)),
                    ],
                  ),
                  SectionCard(
                    title: 'MARKETING',
                    children: [
                      SettingsRow(icon: Icons.campaign_outlined, label: 'Promotions & Tips', toggleValue: _promotions, onToggle: (v) => setState(() => _promotions = v)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
