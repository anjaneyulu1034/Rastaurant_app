import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/demo_data.dart';

class MenuManagerScreen extends StatelessWidget {
  const MenuManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = demoMenuItems.map((e) => e.category).toSet().toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            ScreenBackHeader(
              title: 'Menu Manager',
              trailing: IconButton(
                onPressed: () => context.push('/add-item'),
                icon: const Icon(Icons.add_circle, color: AppColors.primary),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(child: _actionCard(context, Icons.category_outlined, 'Categories', '/categories')),
                  const SizedBox(width: 10),
                  Expanded(child: _actionCard(context, Icons.add, 'Add Item', '/add-item')),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                children: categories.map((cat) {
                  final items = demoMenuItems.where((i) => i.category == cat).toList();
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: ExpansionTile(
                      title: Text(cat, style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.text)),
                      subtitle: Text('${items.length} items', style: const TextStyle(color: AppColors.sub)),
                      children: items.map((item) => ListTile(
                            title: Text(item.name, style: const TextStyle(color: AppColors.text)),
                            trailing: Text('Rs.${item.price}', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
                            onTap: () => context.push('/edit-item?id=${item.id}'),
                          )).toList(),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionCard(BuildContext context, IconData icon, String label, String route) {
    return GestureDetector(
      onTap: () => context.push(route),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 28),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
          ],
        ),
      ),
    );
  }
}
