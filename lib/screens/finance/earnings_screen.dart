import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/demo_data.dart';

class EarningsScreen extends StatefulWidget {
  const EarningsScreen({super.key});

  @override
  State<EarningsScreen> createState() => _EarningsScreenState();
}

class _EarningsScreenState extends State<EarningsScreen> {
  String _tab = 'settlements';

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat('#,##0');
    final weekTotal = demoSettlements.fold(
      (orders: 0, gross: 0, fees: 0, net: 0),
      (acc, s) => (
        orders: acc.orders + s.orders,
        gross: acc.gross + s.grossRevenue,
        fees: acc.fees + s.subFee,
        net: acc.net + s.netPayout,
      ),
    );
    final swiggyCommission = (weekTotal.gross * 0.25).round();
    final moneySaved = swiggyCommission - weekTotal.fees;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenBackHeader(title: 'Earnings & Settlements'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(14),
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.green.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.green.withValues(alpha: 0.4)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.flash_on, color: AppColors.green),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('T+0 Daily Settlement', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.green)),
                              Text('Every 06:00 AM — No waiting', style: TextStyle(fontSize: 12, color: AppColors.sub)),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('Rs.${fmt.format(demoSettlements.first.netPayout)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.green)),
                            const Text('Next payout', style: TextStyle(fontSize: 10, color: AppColors.sub)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Saved vs Swiggy/Zomato (25%)', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(child: _compare('They charge', 'Rs.${fmt.format(swiggyCommission)}', AppColors.red)),
                            Container(width: 1, height: 50, color: AppColors.border),
                            Expanded(child: _compare('FooDeeZ fee', 'Rs.${fmt.format(weekTotal.fees)}', AppColors.primary)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.green.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.trending_up, color: AppColors.green, size: 16),
                              const SizedBox(width: 8),
                              Text('Rs.${fmt.format(moneySaved)} saved this week', style: const TextStyle(color: AppColors.green, fontWeight: FontWeight.w800)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _tabBtn('settlements', 'Settlements'),
                      const SizedBox(width: 8),
                      _tabBtn('breakdown', 'Breakdown'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...demoSettlements.map((s) => Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(s.date, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                                  Text('${s.orders} orders · ${s.tier}', style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('Rs.${fmt.format(s.netPayout)}', style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.green)),
                                Text('Fee: Rs.${s.subFee}', style: const TextStyle(fontSize: 11, color: AppColors.sub)),
                              ],
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _compare(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: AppColors.sub)),
        Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: color)),
      ],
    );
  }

  Widget _tabBtn(String id, String label) {
    final selected = _tab == id;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _tab = id),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : AppColors.card,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(label, textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w700, color: selected ? AppColors.darkText : AppColors.sub)),
        ),
      ),
    );
  }
}
