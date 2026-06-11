import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/foodeez_logo.dart';

class SetupProfileScreen extends StatefulWidget {
  const SetupProfileScreen({super.key});

  @override
  State<SetupProfileScreen> createState() => _SetupProfileScreenState();
}

class _SetupProfileScreenState extends State<SetupProfileScreen> {
  final _description = TextEditingController();
  final _packingFee = TextEditingController(text: '10');
  final _minOrder = TextEditingController(text: '199');
  String _openTime = '10:00 AM';
  String _closeTime = '11:00 PM';

  @override
  void dispose() {
    _description.dispose();
    _packingFee.dispose();
    _minOrder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const FooDeeZLogo(size: 80),
              const SizedBox(height: 16),
              const Text(
                'Complete Your Profile',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.text),
              ),
              const SizedBox(height: 8),
              const Text(
                'A few more details to go live on FooDeeZ',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.sub),
              ),
              const SizedBox(height: 28),
              GestureDetector(
                onTap: () {},
                child: Container(
                  height: 140,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border2, style: BorderStyle.solid),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.camera_alt_outlined, size: 36, color: AppColors.sub),
                      SizedBox(height: 8),
                      Text('Add Restaurant Cover Photo', style: TextStyle(color: AppColors.sub)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _description,
                maxLines: 3,
                style: const TextStyle(color: AppColors.text),
                decoration: const InputDecoration(
                  labelText: 'RESTAURANT DESCRIPTION',
                  labelStyle: TextStyle(fontSize: 11, letterSpacing: 1),
                  hintText: 'Tell customers about your restaurant...',
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _timeBox('OPEN', _openTime),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _timeBox('CLOSE', _closeTime),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _packingFee,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: AppColors.text),
                decoration: const InputDecoration(labelText: 'PACKING FEE (Rs./order)'),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _minOrder,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: AppColors.text),
                decoration: const InputDecoration(labelText: 'MINIMUM ORDER VALUE (Rs.)'),
              ),
              const SizedBox(height: 28),
              PrimaryButton(
                label: 'Go to Dashboard',
                icon: Icons.arrow_forward,
                onPressed: () => context.go('/home'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _timeBox(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.muted, letterSpacing: 1)),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.primary)),
        ],
      ),
    );
  }
}
