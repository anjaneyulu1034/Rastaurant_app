import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  String _period = 'Today';

  static const _periods = ['Today', 'This Week', 'This Month', 'This Year'];

  static const _data = {
    'Today': (revenue: 8460, orders: 24, avgOrder: 352, cancelled: 1, growth: '+12%'),
    'This Week': (revenue: 52400, orders: 168, avgOrder: 311, cancelled: 8, growth: '+8%'),
    'This Month': (revenue: 218000, orders: 642, avgOrder: 339, cancelled: 22, growth: '+15%'),
    'This Year': (revenue: 2460000, orders: 7820, avgOrder: 315, cancelled: 210, growth: '+42%'),
  };

  static const _topItems = [
    ('Chicken Biryani Full', 245, 78400, 92),
    ('Mutton Dum Biryani', 189, 83160, 78),
    ('Chicken 65', 156, 28080, 64),
    ('Butter Naan', 420, 25200, 55),
    ('Dal Makhani', 134, 26800, 48),
  ];

  static const _peakHours = [
    ('12 PM', 18),
    ('1 PM', 24),
    ('2 PM', 14),
    ('7 PM', 22),
    ('8 PM', 28),
    ('9 PM', 20),
  ];

  @override
  Widget build(BuildContext context) {
    final data = _data[_period]!;
    final fmt = NumberFormat('#,##0');
    final maxOrders = _peakHours.map((e) => e.$2).reduce((a, b) => a > b ? a : b);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Analytics', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.text)),
                    TextButton.icon(
                      onPressed: () => context.push('/earnings'),
                      icon: const Icon(Icons.payments_outlined, color: AppColors.primary, size: 18),
                      label: const Text('Earnings', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: ChipTabs(tabs: _periods, active: _period, onChanged: (p) => setState(() => _period = p)),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(14),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.1,
                ),
                delegate: SliverChildListDelegate([
                  _metricCard('Total Revenue', 'Rs.${fmt.format(data.revenue)}', Icons.payments_outlined, AppColors.primary, data.growth),
                  _metricCard('Total Orders', '${data.orders}', Icons.receipt_long_outlined, AppColors.green, data.growth),
                  _metricCard('Avg Order Value', 'Rs.${data.avgOrder}', Icons.trending_up, AppColors.blue, '+5%'),
                  _metricCard('Cancelled', '${data.cancelled}', Icons.cancel_outlined, AppColors.red, '-2%'),
                ]),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 14),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Peak Hours', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.text)),
                    const Text('Orders by time of day', style: TextStyle(fontSize: 12, color: AppColors.sub)),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 140,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: _peakHours.map((h) {
                          final pct = h.$2 / maxOrders;
                          return Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text('${h.$2}', style: const TextStyle(fontSize: 10, color: AppColors.sub)),
                                const SizedBox(height: 4),
                                Flexible(
                                  child: FractionallySizedBox(
                                    heightFactor: pct,
                                    child: Container(
                                      margin: const EdgeInsets.symmetric(horizontal: 4),
                                      decoration: BoxDecoration(
                                        color: h.$2 == maxOrders ? AppColors.primary : AppColors.primary.withValues(alpha: 0.6),
                                        borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(h.$1, style: const TextStyle(fontSize: 9, color: AppColors.sub)),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.all(14),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Top Selling Items', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.text)),
                    const SizedBox(height: 12),
                    ..._topItems.asMap().entries.map((e) {
                      final item = e.value;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: e.key == 0 ? AppColors.primary : AppColors.card2,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text('#${e.key + 1}', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: e.key == 0 ? AppColors.darkText : AppColors.sub)),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(child: Text(item.$1, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.text))),
                                      Text('Rs.${fmt.format(item.$3)}', style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(2),
                                    child: LinearProgressIndicator(
                                      value: item.$4 / 100,
                                      minHeight: 4,
                                      color: e.key == 0 ? AppColors.primary : AppColors.primary.withValues(alpha: 0.6),
                                      backgroundColor: AppColors.border,
                                    ),
                                  ),
                                  Text('${item.$2} orders', style: const TextStyle(fontSize: 11, color: AppColors.sub)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _metricCard(String label, String value, IconData icon, Color color, String growth) {
    final up = growth.startsWith('+');
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 20),
          ),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.text)),
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.sub)),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
            decoration: BoxDecoration(
              color: (up ? AppColors.green : AppColors.red).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(growth, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: up ? AppColors.green : AppColors.red)),
          ),
        ],
      ),
    );
  }
}
