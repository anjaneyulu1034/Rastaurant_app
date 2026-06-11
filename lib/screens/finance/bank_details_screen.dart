import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';

class BankDetailsScreen extends StatelessWidget {
  const BankDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenBackHeader(title: 'Bank Details'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.green.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.green.withValues(alpha: 0.4)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.verified, color: AppColors.green),
                        SizedBox(width: 10),
                        Expanded(child: Text('Bank account verified for T+0 settlements', style: TextStyle(color: AppColors.green, fontWeight: FontWeight.w600))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  _infoRow('Account Holder', 'Biryani House Pvt Ltd'),
                  _infoRow('Account Number', '**** **** 4521'),
                  _infoRow('IFSC Code', 'HDFC0001234'),
                  _infoRow('Bank Name', 'HDFC Bank'),
                  _infoRow('Account Type', 'Current Account'),
                  const SizedBox(height: 24),
                  const Text(
                    'Settlement payouts are credited to this account daily at 06:00 AM via IMPS/NEFT.',
                    style: TextStyle(color: AppColors.sub, height: 1.5),
                  ),
                  const SizedBox(height: 20),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Update Bank Details', style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.sub)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
        ],
      ),
    );
  }
}
