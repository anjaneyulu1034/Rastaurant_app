import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/demo_data.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String _activeCat = 'All';
  late List<MenuItemData> _items;

  @override
  void initState() {
    super.initState();
    _items = List.from(demoMenuItems);
  }

  List<String> get _categories => [
        'All',
        ..._items.map((i) => i.category).toSet(),
      ];

  @override
  Widget build(BuildContext context) {
    final filtered = _items.where((i) => _activeCat == 'All' || i.category == _activeCat).toList();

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
                  const Text('Menu', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.text)),
                  FilledButton.icon(
                    onPressed: () => context.push('/add-item'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.darkText,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                    ),
                    icon: const Icon(Icons.add, size: 20),
                    label: const Text('Add Item', style: TextStyle(fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  _statBox('Total Items', '${_items.length}'),
                  _statBox('Available', '${_items.where((i) => i.available).length}'),
                  _statBox('Unavailable', '${_items.where((i) => !i.available).length}'),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ChipTabs(tabs: _categories, active: _activeCat, onChanged: (c) => setState(() => _activeCat = c)),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(14),
                itemCount: filtered.length,
                itemBuilder: (context, i) => _itemCard(filtered[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statBox(String label, String value) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.primary)),
            Text(label, style: const TextStyle(fontSize: 10, color: AppColors.sub)),
          ],
        ),
      ),
    );
  }

  Widget _itemCard(MenuItemData item) {
    return Opacity(
      opacity: item.available ? 1 : 0.6,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                item.image,
                width: 72,
                height: 72,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 72,
                  height: 72,
                  color: AppColors.card2,
                  child: const Icon(Icons.restaurant, color: AppColors.sub),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _vegDot(item.veg),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(item.name, maxLines: 2, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                      ),
                    ],
                  ),
                  Text(item.category, style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text('Rs.${item.price}', style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.primary)),
                      const SizedBox(width: 10),
                      const Icon(Icons.star, size: 11, color: AppColors.primary),
                      Text(' ${item.rating}', style: const TextStyle(fontSize: 11, color: AppColors.sub)),
                      Text(' · ${item.orders} orders', style: const TextStyle(fontSize: 11, color: AppColors.sub)),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              children: [
                GestureDetector(
                  onTap: () => setState(() => item.available = !item.available),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: (item.available ? AppColors.green : AppColors.red).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: item.available ? AppColors.green : AppColors.red),
                    ),
                    child: Text(
                      item.available ? 'ON' : 'OFF',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: item.available ? AppColors.green : AppColors.red,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => context.push('/edit-item?id=${item.id}'),
                  icon: const Icon(Icons.edit_outlined, color: AppColors.primary, size: 20),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _vegDot(bool veg) {
    final color = veg ? AppColors.green : AppColors.red;
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 1.5),
        borderRadius: BorderRadius.circular(3),
      ),
      alignment: Alignment.center,
      child: Container(width: 7, height: 7, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
    );
  }
}
