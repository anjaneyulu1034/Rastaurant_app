import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/delivery_utils.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/demo_data.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  String _activeTab = 'All';
  final _expanded = <String, bool>{};

  static const _tabs = ['All', 'New', 'Preparing', 'Ready', 'Delivered', 'Cancelled'];

  @override
  Widget build(BuildContext context) {
    final filtered = demoOrders.where((o) {
      if (_activeTab == 'All') return true;
      return o.status == _activeTab.toLowerCase();
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Orders', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.text)),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.red.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text('3 new', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.red)),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: () => context.push('/order-history'),
                        icon: const Icon(Icons.history, color: AppColors.primary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            ChipTabs(tabs: _tabs, active: _activeTab, onChanged: (t) => setState(() => _activeTab = t)),
            const SizedBox(height: 8),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.receipt_long_outlined, size: 52, color: AppColors.sub),
                          SizedBox(height: 12),
                          Text('No orders found', style: TextStyle(color: AppColors.sub)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      itemCount: filtered.length,
                      itemBuilder: (context, i) => _orderCard(filtered[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _orderCard(DemoOrder order) {
    final meta = orderStatusConfig[order.status]!;
    final isExpanded = _expanded[order.id] ?? false;
    final split = calcDeliverySplit(order.total.toDouble(), 40);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _expanded[order.id] = !isExpanded),
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('#${order.id}', style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                        Text(order.customer, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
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
                      Text('Rs.${order.total}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                      Icon(isExpanded ? Icons.expand_less : Icons.expand_more, color: AppColors.sub, size: 16),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded) ...[
            const Divider(height: 1, color: AppColors.border),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Items Ordered', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                  const SizedBox(height: 8),
                  ...order.items.map((item) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(color: AppColors.card2, borderRadius: BorderRadius.circular(8)),
                              child: Text('${item.qty}x', style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                            ),
                            const SizedBox(width: 10),
                            Expanded(child: Text(item.name, style: const TextStyle(color: AppColors.text))),
                            Text('Rs.${item.price * item.qty}', style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                          ],
                        ),
                      )),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.goldTint,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                    ),
                    child: Text(
                      'Delivery split · ${split.slabLabel}\nCustomer: Rs.${split.customerPays}  ·  You pay: Rs.${split.restaurantPays}',
                      style: const TextStyle(fontSize: 12, color: AppColors.sub, height: 1.4),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 14, color: AppColors.sub),
                      const SizedBox(width: 6),
                      Expanded(child: Text(order.address, style: const TextStyle(fontSize: 12, color: AppColors.sub))),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (order.status == 'new')
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.close, color: AppColors.red, size: 16),
                            label: const Text('Reject', style: TextStyle(color: AppColors.red)),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 2,
                          child: FilledButton.icon(
                            onPressed: () {},
                            style: FilledButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: AppColors.darkText),
                            icon: const Icon(Icons.check, size: 16),
                            label: const Text('Accept Order'),
                          ),
                        ),
                      ],
                    ),
                  TextButton(
                    onPressed: () => context.push('/order-detail'),
                    child: const Text('View full details →', style: TextStyle(color: AppColors.primary)),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
