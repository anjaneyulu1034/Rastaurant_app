import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/foodeez_logo.dart';
import '../../data/demo_data.dart';

class RestaurantProfileScreen extends StatefulWidget {
  const RestaurantProfileScreen({super.key});

  @override
  State<RestaurantProfileScreen> createState() => _RestaurantProfileScreenState();
}

class _RestaurantProfileScreenState extends State<RestaurantProfileScreen> {
  final _name = TextEditingController(text: restaurantName);
  final _owner = TextEditingController(text: 'Rajesh Kumar');
  final _phone = TextEditingController(text: '9876543210');
  final _email = TextEditingController(text: 'biryani@house.com');
  final _address = TextEditingController(text: 'Plot 12, KPHB, Kukatpally, Hyderabad');

  @override
  void dispose() {
    _name.dispose();
    _owner.dispose();
    _phone.dispose();
    _email.dispose();
    _address.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            ScreenBackHeader(
              title: 'Restaurant Profile',
              trailing: TextButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile saved!'))),
                child: const Text('Save', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800)),
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: 140,
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: AppColors.card2,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Center(child: Icon(Icons.image_outlined, color: AppColors.sub, size: 40)),
                      ),
                      const Positioned(
                        bottom: -30,
                        left: 36,
                        child: FooDeeZLogo(size: 76, showBorder: true),
                      ),
                    ],
                  ),
                  const SizedBox(height: 44),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _field('RESTAURANT NAME', _name),
                        _field('OWNER NAME', _owner),
                        _field('PHONE', _phone),
                        _field('EMAIL', _email),
                        _field('ADDRESS', _address, maxLines: 2),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.verified, color: AppColors.green),
                              SizedBox(width: 10),
                              Expanded(child: Text('FSSAI: 13617033001234 · Verified', style: TextStyle(color: AppColors.text))),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController c, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: c,
        maxLines: maxLines,
        style: const TextStyle(color: AppColors.text),
        decoration: InputDecoration(labelText: label, labelStyle: const TextStyle(fontSize: 11, letterSpacing: 1)),
      ),
    );
  }
}
