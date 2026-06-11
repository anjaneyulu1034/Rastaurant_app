import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';

class OffersScreen extends StatefulWidget {
  const OffersScreen({super.key});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> {
  final _offers = [
    ('FLAT50', 'Flat Rs.50 off', 'Min order Rs.299', true),
    ('BIRYANI20', '20% off Biryani', 'Valid till Jun 30', true),
    ('FREENAAN', 'Free Naan', 'On orders above Rs.500', false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            ScreenBackHeader(
              title: 'Offers & Promotions',
              trailing: IconButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Create offer coming soon'))),
                icon: const Icon(Icons.add_circle, color: AppColors.primary),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(14),
                itemCount: _offers.length,
                itemBuilder: (context, i) {
                  final offer = _offers[i];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: offer.$4 ? AppColors.primary.withValues(alpha: 0.4) : AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(offer.$1, style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(offer.$2, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                              Text(offer.$3, style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                            ],
                          ),
                        ),
                        Switch(
                          value: offer.$4,
                          onChanged: (_) {},
                          activeThumbColor: AppColors.primary,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
