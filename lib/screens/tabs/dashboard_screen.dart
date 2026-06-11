import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/delivery_utils.dart';
import '../../core/utils/tier_utils.dart';
import '../../core/widgets/foodeez_logo.dart';
import '../../data/demo_data.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  bool _isOpen = true;
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const todayOrders = 24;
    const todayRevenue = 8460;
    const gstMode = GstMode.foodeez;
    const packingFeeConfig = 10.0;
    final tier = getTier(todayOrders);
    final sampleBill = calcFullBill(352, 40, 0, packingFeeConfig, 2, gstMode);
    final settlement = (sampleBill.netRestaurantPayout * todayOrders) - tier.fee;
    final nextTierOrders = tier.max == 999 ? null : tier.max + 1;
    final ordersToNext = nextTierOrders != null ? nextTierOrders - todayOrders : 0;
    final fmt = NumberFormat('#,##0');

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _header(context)),
          SliverToBoxAdapter(child: _settlementBanner(fmt, settlement)),
          SliverToBoxAdapter(child: _tierCard(tier, todayOrders, ordersToNext)),
          SliverToBoxAdapter(child: _statsGrid(fmt, todayRevenue, todayOrders, tier, settlement)),
          SliverToBoxAdapter(child: _zeroCommissionBanner(fmt)),
          SliverToBoxAdapter(child: _quickActions(context)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 18, 14, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Live Orders', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppColors.text)),
                  GestureDetector(
                    onTap: () => context.push('/active-orders'),
                    child: const Text('See all →', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary)),
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, i) => _liveOrderCard(demoOrders[i]),
              childCount: demoOrders.length.clamp(0, 3),
            ),
          ),
          SliverToBoxAdapter(child: _tierTable(tier)),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, MediaQuery.paddingOf(context).top + 12, 16, 14),
      color: AppColors.headerBg,
      child: Row(
        children: [
          const FooDeeZLogo(size: 42, showBorder: false),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(restaurantName, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.text)),
                Text(restaurantLocation, style: TextStyle(fontSize: 12, color: AppColors.sub)),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => _isOpen = !_isOpen),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: (_isOpen ? AppColors.green : AppColors.red).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _isOpen ? AppColors.green : AppColors.red),
              ),
              child: Row(
                children: [
                  ScaleTransition(
                    scale: _isOpen ? Tween(begin: 1.0, end: 1.4).animate(_pulse) : const AlwaysStoppedAnimation(1),
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _isOpen ? AppColors.green : AppColors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _isOpen ? 'Open' : 'Closed',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: _isOpen ? AppColors.green : AppColors.red,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => context.push('/notifications'),
            child: Stack(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(Icons.notifications_outlined, color: AppColors.text, size: 22),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: AppColors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _settlementBanner(NumberFormat fmt, double settlement) {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 14, 14, 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.green.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.green.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: AppColors.green, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.flash_on, color: AppColors.darkText),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('T+0 Settlement Today @ 06:00 AM', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.green)),
                Text('Revenue − Daily Fee = Your Payout', style: TextStyle(fontSize: 11, color: AppColors.sub)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Rs.${fmt.format(settlement.round())}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.green)),
              const Text('credited', style: TextStyle(fontSize: 10, color: AppColors.sub)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tierCard(SubscriptionTier tier, int todayOrders, int ordersToNext) {
    final progress = (todayOrders - tier.min) / (tier.max - tier.min + 1);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.goldTint,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
                  child: Text(tier.label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.darkText)),
                ),
                const SizedBox(height: 6),
                Text(tier.signal, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                const Text("Today's flat fee", style: TextStyle(fontSize: 10, color: AppColors.sub)),
                Text.rich(TextSpan(
                  text: 'Rs.${tier.fee}',
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.primary),
                  children: const [TextSpan(text: '/day', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600))],
                )),
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('$todayOrders', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: AppColors.text)),
                const Text('Orders today', style: TextStyle(fontSize: 11, color: AppColors.sub)),
                const SizedBox(height: 8),
                if (ordersToNext > 0)
                  Text('$ordersToNext more → ${getTier(tier.max + 1).label}', style: const TextStyle(fontSize: 11, color: AppColors.sub)),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(value: progress.clamp(0, 1), minHeight: 4, color: AppColors.primary, backgroundColor: AppColors.border),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statsGrid(NumberFormat fmt, int revenue, int orders, SubscriptionTier tier, double settlement) {
    final stats = [
      ('Today\'s Revenue', 'Rs.${fmt.format(revenue)}', '+12%', AppColors.primary, Icons.payments_outlined),
      ('Today\'s Orders', '$orders', '+8%', AppColors.green, Icons.receipt_long_outlined),
      ('Daily Sub Fee', 'Rs.${tier.fee}', tier.signal, AppColors.blue, Icons.credit_card_outlined),
      ('Net Today', 'Rs.${fmt.format(settlement.round())}', 'T+0', AppColors.orange, Icons.account_balance_wallet_outlined),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: stats.map((s) {
          return SizedBox(
            width: (MediaQuery.sizeOf(context).width - 30) / 2,
            child: Container(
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
                    decoration: BoxDecoration(
                      color: s.$4.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(s.$5, color: s.$4, size: 20),
                  ),
                  const SizedBox(height: 8),
                  Text(s.$2, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.text)),
                  Text(s.$1, style: const TextStyle(fontSize: 11, color: AppColors.sub)),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(s.$3, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.primary)),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _zeroCommissionBanner(NumberFormat fmt) {
    return Container(
      margin: const EdgeInsets.all(14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('₹0 Commission', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.primary)),
              Text('You keep 100% of order revenue', style: TextStyle(fontSize: 12, color: AppColors.sub)),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Rs.${fmt.format(2118)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.green)),
              const Text('Saved vs Swiggy (30%)', style: TextStyle(fontSize: 10, color: AppColors.sub)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _quickActions(BuildContext context) {
    final actions = [
      (Icons.add_circle_outline, 'Add Item', AppColors.primary, '/add-item'),
      (Icons.schedule_outlined, 'Set Hours', AppColors.green, '/timing'),
      (Icons.local_offer_outlined, 'Offers', AppColors.purple, '/offers'),
      (Icons.bar_chart_outlined, 'Analytics', AppColors.blue, '/analytics'),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: actions.map((a) {
          return Expanded(
            child: GestureDetector(
              onTap: () {
                if (a.$4.startsWith('/home')) {
                  context.go(a.$4);
                } else {
                  context.push(a.$4);
                }
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: a.$3.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(a.$1, color: a.$3),
                    ),
                    const SizedBox(height: 7),
                    Text(a.$2, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.text)),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _liveOrderCard(DemoOrder order) {
    final meta = orderStatusConfig[order.status]!;
    final split = calcDeliverySplit(order.total.toDouble(), 40);
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 0, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('#${order.id}', style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                      Text(order.customer, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
                      Text(order.items.map((i) => '${i.name} x${i.qty}').join(', '), maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                      if (split.restaurantPays > 0)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text('You pay Rs.${split.restaurantPays} delivery', style: const TextStyle(fontSize: 11, color: AppColors.orange)),
                        ),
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
                    Text('Rs.${order.total}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.text)),
                    Text(order.time, style: const TextStyle(fontSize: 11, color: AppColors.sub)),
                  ],
                ),
              ],
            ),
          ),
          if (order.status == 'new')
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.close, color: AppColors.red, size: 16),
                    label: const Text('Reject', style: TextStyle(color: AppColors.red, fontWeight: FontWeight.w700)),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    color: AppColors.primary,
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.check, color: AppColors.darkText, size: 16),
                      label: const Text('Accept Order', style: TextStyle(color: AppColors.darkText, fontWeight: FontWeight.w800)),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _tierTable(SubscriptionTier current) {
    final rows = [
      ['T1', '0–9', 'Rs.129', 'Entry'],
      ['T2', '10–19', 'Rs.229', 'Growth'],
      ['T3', '20–29', 'Rs.329', 'Momentum'],
      ['T4', '30–39', 'Rs.429', 'Scaling'],
      ['T5', '40–49', 'Rs.529', 'High Vol'],
    ];
    return Container(
      margin: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            color: AppColors.primary.withValues(alpha: 0.12),
            child: const Row(
              children: [
                Expanded(child: Text('Tier', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 11))),
                Expanded(child: Text('Orders/Day', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 11))),
                Expanded(child: Text('Daily Fee', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 11))),
                Expanded(child: Text('Signal', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 11))),
              ],
            ),
          ),
          ...rows.asMap().entries.map((e) {
            final active = e.value[0] == current.label.replaceAll('ier ', '');
            return Container(
              color: active ? AppColors.primary.withValues(alpha: 0.1) : (e.key.isEven ? const Color(0xFF0D0D0D) : null),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              child: Row(
                children: e.value.map((c) => Expanded(
                  child: Text(c, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: active ? AppColors.primary : AppColors.sub, fontWeight: active ? FontWeight.w800 : FontWeight.normal)),
                )).toList(),
              ),
            );
          }),
        ],
      ),
    );
  }
}
