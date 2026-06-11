import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faqs = [
      ('How does T+0 settlement work?', 'Your daily earnings are credited at 06:00 AM the next day with no commission — only a flat subscription fee.'),
      ('What is the delivery fee split?', 'Based on order value, delivery cost is shared between customer and restaurant per our slab policy.'),
      ('How do subscription tiers work?', 'Daily flat fee depends on order count. More orders = higher tier, capped at Rs.999/day.'),
      ('Can I change delivery radius?', 'Yes, update anytime in Delivery Radius settings. Changes apply to new customer searches immediately.'),
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenBackHeader(title: 'Help & Support'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(14),
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.headset_mic_outlined, color: AppColors.primary, size: 36),
                        SizedBox(height: 10),
                        Text('Partner Support', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.text)),
                        Text('Available 9 AM – 9 PM', style: TextStyle(color: AppColors.sub)),
                        SizedBox(height: 12),
                        Text('support@foodeez.in  ·  1800-FOODEEZ', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text('FREQUENTLY ASKED', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.muted, letterSpacing: 1)),
                  const SizedBox(height: 10),
                  ...faqs.map((f) => Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: ExpansionTile(
                          title: Text(f.$1, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.text, fontSize: 14)),
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                              child: Text(f.$2, style: const TextStyle(color: AppColors.sub, height: 1.5)),
                            ),
                          ],
                        ),
                      )),
                  const SizedBox(height: 16),
                  PrimaryButton(
                    label: 'Chat with Support',
                    icon: Icons.chat_outlined,
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Opening support chat...'))),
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
