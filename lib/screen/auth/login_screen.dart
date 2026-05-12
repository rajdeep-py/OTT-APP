import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:pinput/pinput.dart';
import '../../theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../cards/auth/support_bottomsheet.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final PageController _pageController = PageController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  int _currentPage = 0;

  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
    setState(() => _currentPage = 1);
  }

  void _previousPage() {
    _pageController.previousPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
    setState(() => _currentPage = 0);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authProvider, (previous, next) {
      if (next.user != null) {
        context.go('/home');
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (_currentPage == 1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: _previousPage,
                    icon: const Icon(IconsaxPlusLinear.arrow_left_1),
                  ),
                ),
              ),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [_buildPhoneSlide(), _buildOTPSlide()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhoneSlide() {
    return Padding(
      padding: AppTheme.defaultPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTheme.sectionVerticalGap,
          AppTheme.buildHeader(
            title: "Welcome to Sonix",
            tagline: "ENTER YOUR PHONE NUMBER TO CONTINUE",
          ),
          AppTheme.sectionVerticalGap,
          // Phone Input Field
          Container(
            decoration: AppTheme.cardDecoration,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                const Text("🇮🇳", style: TextStyle(fontSize: 24)),
                const SizedBox(width: 12),
                const Text(
                  "+91",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  height: 24,
                  width: 1,
                  color: Colors.white.withAlpha(26),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    style: const TextStyle(
                      fontSize: 18,
                      color: AppTheme.textPrimary,
                    ),
                    decoration: const InputDecoration(
                      hintText: "00000 00000",
                      hintStyle: TextStyle(color: AppTheme.textMuted),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          AppTheme.sectionVerticalGap,
          ElevatedButton(onPressed: _nextPage, child: const Text("SEND OTP")),
          AppTheme.verticalGap,
          Center(
            child: RichText(
              text: TextSpan(
                style: AppTheme.descriptionStyle,
                children: [
                  const TextSpan(text: "Having trouble signing in? "),
                  TextSpan(
                    text: "Contact Support",
                    style: const TextStyle(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => SupportBottomSheet.show(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOTPSlide() {
    return Padding(
      padding: AppTheme.defaultPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTheme.sectionVerticalGap,
          AppTheme.buildHeader(
            title: "Verify OTP",
            tagline: "SENT TO +91 ${_phoneController.text}",
          ),
          AppTheme.sectionVerticalGap,
          // OTP Input (Pinput)
          Center(
            child: Pinput(
              length: 4,
              controller: _otpController,
              defaultPinTheme: PinTheme(
                width: 64,
                height: 64,
                textStyle: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withAlpha(13)),
                ),
              ),
              focusedPinTheme: PinTheme(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.primaryColor, width: 2),
                ),
              ),
            ),
          ),
          AppTheme.sectionVerticalGap,
          ElevatedButton(
            onPressed: () {
              ref.read(authProvider.notifier).login(_phoneController.text);
            },
            child: const Text("VERIFY & CONTINUE"),
          ),
          AppTheme.verticalGap,
          Center(
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: AppTheme.descriptionStyle,
                children: [
                  const TextSpan(text: "Didn't receive the code? "),
                  TextSpan(
                    text: "Resend",
                    style: const TextStyle(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const TextSpan(text: "\nor "),
                  TextSpan(
                    text: "Get Support",
                    style: const TextStyle(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => SupportBottomSheet.show(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
