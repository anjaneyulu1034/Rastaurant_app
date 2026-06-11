import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  int _step = 1;
  final _restName = TextEditingController();
  final _ownerName = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _address = TextEditingController();
  final _city = TextEditingController();
  final _pincode = TextEditingController();
  final _fssai = TextEditingController();
  final _gst = TextEditingController();
  final _pan = TextEditingController();
  final _account = TextEditingController();
  final _ifsc = TextEditingController();

  String _entityType = '';
  String _restType = '';
  final _cuisines = <String>{};
  bool _gstExempt = false;
  String _gstMode = '';
  double _radius = 5;
  bool _agreed = false;

  static const _steps = [
    'Legal Entity',
    'Restaurant',
    'Contact',
    'FSSAI',
    'GST & Tax',
    'PAN & Bank',
    'Fees & Radius',
    'Agreement',
  ];

  static const _cuisineTypes = [
    'Biryani', 'Pizza', 'South Indian', 'Chinese', 'North Indian', 'Fast Food',
  ];

  @override
  void dispose() {
    _restName.dispose();
    _ownerName.dispose();
    _phone.dispose();
    _email.dispose();
    _address.dispose();
    _city.dispose();
    _pincode.dispose();
    _fssai.dispose();
    _gst.dispose();
    _pan.dispose();
    _account.dispose();
    _ifsc.dispose();
    super.dispose();
  }

  void _next() {
    if (_step < 8) {
      setState(() => _step++);
    } else {
      context.go('/setup-profile');
    }
  }

  void _back() {
    if (_step > 1) {
      setState(() => _step--);
    } else {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            ScreenBackHeader(
              title: 'Partner Registration',
              onBack: _back,
              trailing: Text(
                'Step $_step/8',
                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: LinearProgressIndicator(
                value: _step / 8,
                backgroundColor: AppColors.border,
                color: AppColors.primary,
                minHeight: 4,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _steps[_step - 1],
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.text),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: _buildStep(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: PrimaryButton(
                label: _step == 8 ? 'Submit & Continue' : 'Next Step',
                enabled: _step != 8 || _agreed,
                icon: Icons.arrow_forward,
                onPressed: _next,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep() {
    return switch (_step) {
      1 => _entityStep(),
      2 => _restaurantStep(),
      3 => _contactStep(),
      4 => _fssaiStep(),
      5 => _gstStep(),
      6 => _bankStep(),
      7 => _feesStep(),
      _ => _agreementStep(),
    };
  }

  Widget _labelField(String label, TextEditingController c, {TextInputType? type}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.muted, letterSpacing: 1)),
          const SizedBox(height: 8),
          TextField(
            controller: c,
            keyboardType: type,
            style: const TextStyle(color: AppColors.text),
            decoration: const InputDecoration(hintText: 'Enter details'),
          ),
        ],
      ),
    );
  }

  Widget _chipSelect(String label, List<String> options, String selected, ValueChanged<String> onSelect) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.muted, letterSpacing: 1)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((o) {
            final sel = selected == o;
            return GestureDetector(
              onTap: () => onSelect(o),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: sel ? AppColors.primary.withValues(alpha: 0.15) : AppColors.card,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: sel ? AppColors.primary : AppColors.border),
                ),
                child: Text(o, style: TextStyle(color: sel ? AppColors.primary : AppColors.sub, fontWeight: FontWeight.w600)),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 14),
      ],
    );
  }

  Widget _entityStep() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _chipSelect('LEGAL ENTITY TYPE', const [
            'Sole Proprietorship',
            'Partnership Firm',
            'Private Limited',
            'LLP',
          ], _entityType, (v) => setState(() => _entityType = v)),
          _labelField('LEGAL BUSINESS NAME *', _restName),
        ],
      );

  Widget _restaurantStep() => Column(
        children: [
          _labelField('RESTAURANT NAME *', _restName),
          _labelField('OWNER NAME *', _ownerName),
          _chipSelect('RESTAURANT TYPE', const [
            'Dine-in + Delivery',
            'Delivery Only',
            'Cloud Kitchen',
            'Cafe / Bakery',
          ], _restType, (v) => setState(() => _restType = v)),
          const Text('CUISINES', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.muted, letterSpacing: 1)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _cuisineTypes.map((c) {
              final sel = _cuisines.contains(c);
              return FilterChip(
                label: Text(c),
                selected: sel,
                onSelected: (v) => setState(() => v ? _cuisines.add(c) : _cuisines.remove(c)),
                selectedColor: AppColors.primary.withValues(alpha: 0.2),
                checkmarkColor: AppColors.primary,
              );
            }).toList(),
          ),
        ],
      );

  Widget _contactStep() => Column(
        children: [
          _labelField('PHONE *', _phone, type: TextInputType.phone),
          _labelField('EMAIL *', _email, type: TextInputType.emailAddress),
          _labelField('ADDRESS *', _address),
          _labelField('CITY *', _city),
          _labelField('PINCODE *', _pincode, type: TextInputType.number),
        ],
      );

  Widget _fssaiStep() => Column(
        children: [
          _labelField('FSSAI LICENSE NUMBER *', _fssai),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.green.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.green.withValues(alpha: 0.4)),
            ),
            child: const Row(
              children: [
                Icon(Icons.verified, color: AppColors.green),
                SizedBox(width: 10),
                Expanded(child: Text('FSSAI verification will run on submit', style: TextStyle(color: AppColors.green, fontSize: 13))),
              ],
            ),
          ),
        ],
      );

  Widget _gstStep() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SwitchListTile(
            title: const Text('GST Exempt', style: TextStyle(color: AppColors.text)),
            value: _gstExempt,
            onChanged: (v) => setState(() => _gstExempt = v),
            activeThumbColor: AppColors.primary,
          ),
          if (!_gstExempt) _labelField('GST NUMBER', _gst),
          _chipSelect('GST FILING MODE', const ['Self-filed GST', 'FooDeeZ-managed GST'], _gstMode, (v) => setState(() => _gstMode = v)),
        ],
      );

  Widget _bankStep() => Column(
        children: [
          _labelField('PAN NUMBER *', _pan),
          _labelField('BANK ACCOUNT NUMBER *', _account, type: TextInputType.number),
          _labelField('IFSC CODE *', _ifsc),
        ],
      );

  Widget _feesStep() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('DELIVERY VISIBILITY RADIUS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.muted, letterSpacing: 1)),
          Text('${_radius.round()} km', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: AppColors.primary)),
          Slider(
            value: _radius,
            min: 1,
            max: 10,
            divisions: 9,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _radius = v),
          ),
          const Text('Customers within this radius can discover your restaurant', style: TextStyle(color: AppColors.sub, fontSize: 13)),
        ],
      );

  Widget _agreementStep() => Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: const Text(
              'By registering, you agree to FooDeeZ Partner Terms including T+0 settlement, flat daily subscription fees (no commission), delivery fee split policy, and UPI mandate for subscription billing.',
              style: TextStyle(color: AppColors.textSub, height: 1.5),
            ),
          ),
          const SizedBox(height: 16),
          CheckboxListTile(
            value: _agreed,
            onChanged: (v) => setState(() => _agreed = v ?? false),
            title: const Text('I agree to Partner Terms & Conditions', style: TextStyle(color: AppColors.text)),
            activeColor: AppColors.primary,
            controlAffinity: ListTileControlAffinity.leading,
          ),
        ],
      );
}
