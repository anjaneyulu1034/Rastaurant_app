import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/demo_data.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = demoOrders.where((o) => o.status == 'delivered' || o.status == 'cancelled').toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenBackHeader(title: 'Order History'),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(14),
                itemCount: history.length,
                itemBuilder: (context, i) {
                  final order = history[i];
                  final meta = orderStatusConfig[order.status]!;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('#${order.id}', style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                              Text(order.customer, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                              Text(order.time, style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Color(meta.color).withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(meta.label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(meta.color))),
                            ),
                            Text('Rs.${order.total}', style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.text)),
                          ],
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
