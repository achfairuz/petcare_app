import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_padding.dart';
import 'package:petcare_app/core/constants/app_texts.dart';
import 'dart:async';

import 'package:petcare_app/core/constants/constant.dart';
import 'package:petcare_app/features/widget/button_primary.dart';
import 'package:petcare_app/features/widget/notification_widget.dart';
import 'package:petcare_app/features/widget/otp_verification_widget.dart';
import 'package:petcare_app/features/widget/string_mask_email.dart';

class VerifiedEmailPage extends StatefulWidget {
  final String email;
  const VerifiedEmailPage({super.key, required this.email});

  @override
  State<VerifiedEmailPage> createState() => _VerifiedEmailPageState();
}

class _VerifiedEmailPageState extends State<VerifiedEmailPage> {
  late List<TextEditingController> _verifiedControllers;
  int _secondRemaining = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _verifiedControllers = List.generate(4, (index) => TextEditingController());
    _startTimer();
  }

  void _startTimer() {
    _secondRemaining = 60;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondRemaining == 0) {
        _timer?.cancel();
      } else {
        setState(() {
          _secondRemaining--;
        });
      }
    });
  }

  @override
  void dispose() {
    for (var c in _verifiedControllers) {
      c.dispose();
    }
    _timer?.cancel();
    super.dispose();
  }

  void _resendCode() {
    _startTimer();
    successDialogAlert(context, "Verification code resent!", () {
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final email = widget.email.toString();
    final maskedEmail = maskEmail(email, showFirst: 4);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: AppPadding.screen,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Enter your Verification Code",
                    style: AppTextStyles.title,
                  ),
                  SizedBox(height: 20),
                  otpInputBoxes(context, _verifiedControllers),
                  const SizedBox(height: 20),

                  Text(
                    "00:${_secondRemaining.toString().padLeft(2, '0')}",
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: TextSizes.body,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 16),
                  RichText(
                    textAlign: TextAlign.start,
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                      children: [
                        TextSpan(
                          text: "We sent a verification code to your email\n",
                        ),
                        TextSpan(
                          text: maskedEmail,
                          style: TextStyle(color: AppColors.primary),
                        ),
                        TextSpan(text: ". You can check your email."),
                      ],
                    ),
                  ),
                  SizedBox(height: 60),
                  ButtonPrimary(
                    text: 'Resend Code',
                    secondaryBtn: true,
                    onPressed: _secondRemaining == 0 ? _resendCode : null,
                  ),
                  SizedBox(height: 20),
                  ButtonPrimary(
                    text: 'Verify',
                    onPressed: () => Navigator.pushNamed(context, '/login'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
