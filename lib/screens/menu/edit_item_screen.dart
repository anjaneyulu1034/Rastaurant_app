import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/demo_data.dart';

class EditItemScreen extends StatefulWidget {
  const EditItemScreen({super.key, this.itemId});

  final String? itemId;

  @override
  State<EditItemScreen> createState() => _EditItemScreenState();
}

class _EditItemScreenState extends State<EditItemScreen> {
  late final TextEditingController _name;
  late final TextEditingController _price;
  late bool _available;

  @override
  void initState() {
    super.initState();
    final item = demoMenuItems.firstWhere(
      (i) => i.id == widget.itemId,
      orElse: () => demoMenuItems.first,
    );
    _name = TextEditingController(text: item.name);
    _price = TextEditingController(text: '${item.price}');
    _available = item.available;
  }

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            ScreenBackHeader(
              title: 'Edit Item',
              trailing: TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Item updated!')));
                  context.pop();
                },
                child: const Text('Save', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800)),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TextField(controller: _name, style: const TextStyle(color: AppColors.text), decoration: const InputDecoration(labelText: 'ITEM NAME')),
                  const SizedBox(height: 14),
                  TextField(controller: _price, keyboardType: TextInputType.number, style: const TextStyle(color: AppColors.text), decoration: const InputDecoration(labelText: 'PRICE (Rs.)')),
                  const SizedBox(height: 14),
                  SwitchListTile(
                    title: const Text('Available', style: TextStyle(color: AppColors.text)),
                    value: _available,
                    onChanged: (v) => setState(() => _available = v),
                    activeThumbColor: AppColors.primary,
                  ),
                  const SizedBox(height: 24),
                  OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Item deleted')));
                      context.pop();
                    },
                    icon: const Icon(Icons.delete_outline, color: AppColors.red),
                    label: const Text('Delete Item', style: TextStyle(color: AppColors.red)),
                    style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.red)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
