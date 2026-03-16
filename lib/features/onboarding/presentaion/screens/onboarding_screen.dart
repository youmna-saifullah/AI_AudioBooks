import 'package:flutter/material.dart';
import '../../../../core/extensions/responsive_extension.dart';
import '../../../../core/theme/app_text_style.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              16.ht,
              Text(
                'TODO Onboarding Screen',
                style: AppTextStyles.headingMedium.copyWith(fontSize: 22.sp),
                textAlign: TextAlign.center,
              ),
              12.ht,
              SizedBox(
                width: 310.w,
                child: Text(
                  'Give a book and get a clear AI-powered summary with key ideas, highlights, and quick takeaways.',
                  style: AppTextStyles.bodyLarge.copyWith(fontSize: 15.sp),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
