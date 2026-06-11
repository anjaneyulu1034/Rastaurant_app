import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';

class TimingScreen extends StatefulWidget {
  const TimingScreen({super.key});

  @override
  State<TimingScreen> createState() => _TimingScreenState();
}

class _TimingScreenState extends State<TimingScreen> {
  final _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  final _open = '10:00 AM';
  final _close = '11:00 PM';
  final _enabled = List.filled(7, true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenBackHeader(title: 'Opening Hours'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _timeBlock('Opens', _open),
                        const Icon(Icons.arrow_forward, color: AppColors.sub),
                        _timeBlock('Closes', _close),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text('WEEKLY SCHEDULE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.muted, letterSpacing: 1)),
                  const SizedBox(height: 10),
                  ...List.generate(7, (i) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 40, child: Text(_days[i], style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.text))),
                          Expanded(child: Text('$_open – $_close', style: const TextStyle(color: AppColors.sub))),
                          Switch(
                            value: _enabled[i],
                            onChanged: (v) => setState(() => _enabled[i] = v),
                            activeThumbColor: AppColors.primary,
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 20),
                  PrimaryButton(label: 'Save Hours', onPressed: () => Navigator.pop(context)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _timeBlock(String label, String time) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: AppColors.sub)),
        Text(time, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.primary)),
      ],
    );
  }
}
