import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/foodeez_logo.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.phone});

  final String phone;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _controllers = List.generate(4, (_) => TextEditingController());
  final _focusNodes = List.generate(4, (_) => FocusNode());
  int _timer = 30;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {
        if (_timer > 0) {
          _timer--;
        } else {
          _canResend = true;
        }
      });
      return _timer > 0;
    });
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  bool get _complete => _controllers.every((c) => c.text.isNotEmpty);

  void _verify() {
    final otp = _controllers.map((c) => c.text).join();
    if (otp == '1234') {
      context.go('/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Wrong OTP! Use 1234 for testing')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            ScreenBackHeader(title: '', onBack: () => context.pop()),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  children: [
                    const FooDeeZLogo(size: 72),
                    const SizedBox(height: 16),
                    const Text(
                      'Verify OTP',
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.text),
                    ),
                    const SizedBox(height: 8),
                    Text('Sent to +91 ${widget.phone}', style: const TextStyle(color: AppColors.sub)),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(4, (i) {
                        return Padding(
                          padding: EdgeInsets.only(right: i < 3 ? 14 : 0),
                          child: SizedBox(
                            width: 65,
                            child: TextField(
                              controller: _controllers[i],
                              focusNode: _focusNodes[i],
                              textAlign: TextAlign.center,
                              keyboardType: TextInputType.number,
                              maxLength: 1,
                              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w900,
                                color: AppColors.primary,
                              ),
                              decoration: InputDecoration(
                                counterText: '',
                                filled: true,
                                fillColor: _controllers[i].text.isNotEmpty
                                    ? AppColors.goldTint
                                    : AppColors.card,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18),
                                  borderSide: BorderSide(
                                    color: _controllers[i].text.isNotEmpty
                                        ? AppColors.primary
                                        : AppColors.border2,
                                    width: 2,
                                  ),
                                ),
                              ),
                              onChanged: (val) {
                                setState(() {});
                                if (val.isNotEmpty && i < 3) {
                                  _focusNodes[i + 1].requestFocus();
                                }
                              },
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 16),
                    if (_canResend)
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _timer = 30;
                            _canResend = false;
                            for (final c in _controllers) {
                              c.clear();
                            }
                          });
                          _startTimer();
                        },
                        child: const Text(
                          'Resend OTP',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      )
                    else
                      Text.rich(
                        TextSpan(
                          text: 'Resend in ',
                          style: const TextStyle(color: AppColors.sub),
                          children: [
                            TextSpan(
                              text: '${_timer}s',
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 8),
                    const Text('Test OTP: 1234', style: TextStyle(fontSize: 11, color: Color(0xFF444444))),
                    const Spacer(),
                    PrimaryButton(
                      label: 'Verify & Continue',
                      enabled: _complete,
                      icon: Icons.arrow_forward,
                      onPressed: _verify,
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
