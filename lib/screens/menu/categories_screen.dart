import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/demo_data.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late List<String> _categories;

  @override
  void initState() {
    super.initState();
    _categories = demoMenuItems.map((e) => e.category).toSet().toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            ScreenBackHeader(
              title: 'Categories',
              trailing: IconButton(
                onPressed: () => setState(() => _categories.add('New Category ${_categories.length + 1}')),
                icon: const Icon(Icons.add, color: AppColors.primary),
              ),
            ),
            Expanded(
              child: ReorderableListView.builder(
                padding: const EdgeInsets.all(14),
                itemCount: _categories.length,
                onReorder: (oldIndex, newIndex) {
                  setState(() {
                    if (newIndex > oldIndex) newIndex--;
                    final item = _categories.removeAt(oldIndex);
                    _categories.insert(newIndex, item);
                  });
                },
                itemBuilder: (context, i) {
                  final cat = _categories[i];
                  final count = demoMenuItems.where((m) => m.category == cat).length;
                  return Container(
                    key: ValueKey(cat),
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.drag_handle, color: AppColors.sub),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(cat, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                              Text('$count items', style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => setState(() => _categories.removeAt(i)),
                          icon: const Icon(Icons.delete_outline, color: AppColors.red, size: 20),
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
