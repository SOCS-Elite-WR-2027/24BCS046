import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../constants/app_spacing.dart';
import '../repositories/auth_repository.dart';
import '../repositories/onboarding_repository.dart';
import '../widgets/app_logo.dart';

/// Animated launch screen that routes to Onboarding, Login, or Home.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onboardingRepository,
    required this.authRepository,
    this.delay = const Duration(milliseconds: 1600),
  });

  final OnboardingRepository onboardingRepository;
  final AuthRepository authRepository;
  final Duration delay;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();
    _navTimer = Timer(widget.delay, _navigateNext);
  }

  Future<void> _navigateNext() async {
    if (!mounted) return;
    final completed = await widget.onboardingRepository.isOnboardingCompleted();
    if (!mounted) return;

    if (!completed) {
      Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
      return;
    }

    final user = await widget.authRepository.getCurrentUser();
    if (!mounted) return;

    Navigator.pushReplacementNamed(
      context,
      user != null ? AppRoutes.home : AppRoutes.login,
    );
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryLight, AppColors.background],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppLogo(size: 96),
                      SizedBox(height: AppSpacing.xl),
                      SizedBox(
                        width: 28,
                        height: 28,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
