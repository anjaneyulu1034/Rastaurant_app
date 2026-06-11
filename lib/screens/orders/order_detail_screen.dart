import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/delivery_utils.dart';
import '../../core/widgets/common_widgets.dart';

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const subtotal = 770.0;
    const deliveryFee = 40.0;
    const discount = 85.0;
    const gstMode = GstMode.foodeez;
    const packingFeeConfig = 10.0;
    const items = [
      ('Special Chicken Biryani Full', 2, 320, false),
      ('Butter Naan (2 pcs)', 2, 60, true),
      ('Mango Lassi', 1, 90, true),
    ];
    final bill = calcFullBill(subtotal, deliveryFee, discount, packingFeeConfig, items.length, gstMode);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            ScreenBackHeader(
              title: 'Order #FDZ10421',
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.orange.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text('Preparing', style: TextStyle(color: AppColors.orange, fontWeight: FontWeight.w700)),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _card('CUSTOMER DETAILS', [
                    ListTile(
                      leading: CircleAvatar(backgroundColor: AppColors.primary, child: const Text('R', style: TextStyle(color: AppColors.darkText, fontWeight: FontWeight.w900))),
                      title: const Text('Rahul Kumar', style: TextStyle(color: AppColors.text, fontWeight: FontWeight.w700)),
                      subtitle: const Text('+91 9876543210', style: TextStyle(color: AppColors.sub)),
                      trailing: CircleAvatar(backgroundColor: AppColors.primary, child: const Icon(Icons.call, color: AppColors.darkText, size: 18)),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Icon(Icons.location_on_outlined, size: 14, color: AppColors.sub),
                          SizedBox(width: 6),
                          Expanded(child: Text('Flat 302, Sunrise Apts, KPHB Colony, Hyderabad', style: TextStyle(fontSize: 12, color: AppColors.sub))),
                        ],
                      ),
                    ),
                  ]),
                  const SizedBox(height: 12),
                  _card('ORDER ITEMS', [
                    ...items.map((i) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Row(
                            children: [
                              Text('${i.$2}x', style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                              const SizedBox(width: 10),
                              Expanded(child: Text(i.$1, style: const TextStyle(color: AppColors.text))),
                              Text('Rs.${i.$3 * i.$2}', style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                            ],
                          ),
                        )),
                  ]),
                  const SizedBox(height: 12),
                  _card('BILL BREAKDOWN', [
                    _line('Subtotal', 'Rs.${bill.subtotal.round()}'),
                    _line('Packing Fee', 'Rs.${bill.packingFee}'),
                    _line('Delivery (customer)', 'Rs.${bill.deliveryFeeCustomer}'),
                    _line('GST (5%)', 'Rs.${bill.gstAmount}'),
                    _line('Discount', '-Rs.${discount.round()}', color: AppColors.green),
                    const Divider(color: AppColors.border),
                    _line('Customer Total', 'Rs.${bill.customerTotal.round()}', bold: true),
                    const SizedBox(height: 8),
                    _line('Your Net Payout', 'Rs.${bill.netRestaurantPayout.round()}', bold: true, color: AppColors.primary),
                  ]),
                  const SizedBox(height: 16),
                  PrimaryButton(
                    label: 'Mark as Ready for Pickup',
                    icon: Icons.check_circle_outline,
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(String title, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Text(title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.muted, letterSpacing: 1)),
          ),
          ...children,
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _line(String label, String value, {bool bold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: AppColors.sub, fontWeight: bold ? FontWeight.w700 : FontWeight.normal)),
          Text(value, style: TextStyle(color: color ?? AppColors.text, fontWeight: bold ? FontWeight.w900 : FontWeight.w600)),
        ],
      ),
    );
  }
}
