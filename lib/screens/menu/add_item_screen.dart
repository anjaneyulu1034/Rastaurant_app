import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _name = TextEditingController();
  final _price = TextEditingController();
  final _desc = TextEditingController();
  final _prepTime = TextEditingController();
  bool _isVeg = true;
  String _category = '';
  String _spice = 'Medium';

  static const _categories = ['Biryani', 'Starters', 'Main Course', 'Bread', 'Desserts', 'Drinks'];
  static const _spiceLevels = ['Mild', 'Medium', 'Spicy', 'Very Spicy'];

  bool get _valid => _name.text.length > 2 && _price.text.isNotEmpty && _category.isNotEmpty;

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    _desc.dispose();
    _prepTime.dispose();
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
              title: 'Add Menu Item',
              trailing: TextButton(
                onPressed: _valid
                    ? () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${_name.text} added to menu!')),
                        );
                        context.pop();
                      }
                    : null,
                child: Text('Save', style: TextStyle(color: _valid ? AppColors.primary : AppColors.sub, fontWeight: FontWeight.w800)),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Container(
                    height: 140,
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border2),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.camera_alt_outlined, size: 36, color: AppColors.sub),
                        SizedBox(height: 8),
                        Text('Add Item Photo', style: TextStyle(color: AppColors.sub)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _vegBtn(true, 'Vegetarian')),
                      const SizedBox(width: 10),
                      Expanded(child: _vegBtn(false, 'Non-Veg')),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _field('ITEM NAME *', _name, 'e.g. Special Chicken Biryani'),
                  _field('PRICE (Rs.) *', _price, 'e.g. 320', numeric: true),
                  _field('DESCRIPTION', _desc, 'Describe this dish...'),
                  _field('PREPARATION TIME (mins)', _prepTime, 'e.g. 25', numeric: true),
                  const Text('CATEGORY *', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.muted, letterSpacing: 1)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _categories.map((c) => ChoiceChip(
                          label: Text(c),
                          selected: _category == c,
                          onSelected: (_) => setState(() => _category = c),
                          selectedColor: AppColors.primary.withValues(alpha: 0.2),
                        )).toList(),
                  ),
                  const SizedBox(height: 16),
                  const Text('SPICE LEVEL', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.muted, letterSpacing: 1)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: _spiceLevels.map((s) => ChoiceChip(
                          label: Text(s),
                          selected: _spice == s,
                          onSelected: (_) => setState(() => _spice = s),
                          selectedColor: AppColors.primary.withValues(alpha: 0.2),
                        )).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _vegBtn(bool veg, String label) {
    final selected = _isVeg == veg;
    final color = veg ? AppColors.green : AppColors.red;
    return GestureDetector(
      onTap: () => setState(() => _isVeg = veg),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? color.withValues(alpha: 0.12) : AppColors.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: selected ? color : AppColors.border2),
        ),
        child: Text(label, textAlign: TextAlign.center, style: TextStyle(color: selected ? color : AppColors.sub, fontWeight: FontWeight.w700)),
      ),
    );
  }

  Widget _field(String label, TextEditingController c, String hint, {bool numeric = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.muted, letterSpacing: 1)),
          const SizedBox(height: 8),
          TextField(
            controller: c,
            keyboardType: numeric ? TextInputType.number : TextInputType.text,
            style: const TextStyle(color: AppColors.text),
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(hintText: hint),
          ),
        ],
      ),
    );
  }
}
