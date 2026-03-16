import '../../../../app/injection_container.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/responsive_extension.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../domain/entities/splash_content.dart';
import '../../domain/usecases/get_splash_content_usecase.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  SplashContent _content = const SplashContent(
    title: 'Welcome to AI AudioBooks.',
  );

  @override
  void initState() {
    super.initState();
    _loadContent();
  }

  Future<void> _loadContent() async {
    final useCase = di<GetSplashContentUseCase>();
    final content = await useCase();

    if (!mounted) return;

    setState(() {
      _content = content;
    });

    // Increase splash visibility duration.
    await Future<void>.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    context.go(RouteNames.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 112.w,
                height: 112.w,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: context.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(24.r),
                ),
                child: Image.asset(AppAssets.logo, fit: BoxFit.contain),
              ),
              24.ht,
              Text(
                _content.title,
                style: AppTextStyles.headingLarge.copyWith(fontSize: 26.sp),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
