import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';

class DeliveryRadiusScreen extends StatefulWidget {
  const DeliveryRadiusScreen({super.key});

  @override
  State<DeliveryRadiusScreen> createState() => _DeliveryRadiusScreenState();
}

class _DeliveryRadiusScreenState extends State<DeliveryRadiusScreen> {
  double _radius = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenBackHeader(title: 'Delivery Radius'),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.goldTint,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.primary.withValues(alpha: 0.4)),
                      ),
                      child: Column(
                        children: [
                          Text('${_radius.round()} km', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: AppColors.primary)),
                          const Text('Visibility radius', style: TextStyle(color: AppColors.sub)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Slider(
                      value: _radius,
                      min: 1,
                      max: 10,
                      divisions: 9,
                      activeColor: AppColors.primary,
                      label: '${_radius.round()} km',
                      onChanged: (v) => setState(() => _radius = v),
                    ),
                    const Text(
                      'Customers within this radius can discover and order from your restaurant. Changes apply immediately for new searches.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.sub, height: 1.5),
                    ),
                    const Spacer(),
                    PrimaryButton(
                      label: 'Save Radius',
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Delivery radius set to ${_radius.round()} km')),
                        );
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
