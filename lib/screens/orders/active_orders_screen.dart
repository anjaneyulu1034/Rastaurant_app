import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/demo_data.dart';

class ActiveOrdersScreen extends StatelessWidget {
  const ActiveOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final active = demoOrders.where((o) => ['new', 'preparing', 'ready'].contains(o.status)).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenBackHeader(title: 'Active Orders'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                ),
                child: Text('${active.length} orders need your attention', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(14),
                itemCount: active.length,
                itemBuilder: (context, i) {
                  final order = active[i];
                  final meta = orderStatusConfig[order.status]!;
                  return GestureDetector(
                    onTap: () => context.push('/order-detail'),
                    child: Container(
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
                                Text(order.items.map((e) => e.name).join(', '), maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: AppColors.sub)),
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
                              Text('Rs.${order.total}', style: const TextStyle(fontWeight: FontWeight.w900)),
                              Text(order.time, style: const TextStyle(fontSize: 11, color: AppColors.sub)),
                            ],
                          ),
                        ],
                      ),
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
