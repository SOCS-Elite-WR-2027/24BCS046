import 'package:material_ui/material_ui.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../constants/app_spacing.dart';
import '../repositories/onboarding_repository.dart';
import '../widgets/app_button.dart';

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.title,
    required this.subtitle,
    required this.primaryIcon,
    required this.accentIcon,
    required this.backdropColor,
    required this.iconColor,
  });

  final String title;
  final String subtitle;
  final IconData primaryIcon;
  final IconData accentIcon;
  final Color backdropColor;
  final Color iconColor;
}

/// Three-page onboarding flow introducing FurryFriends Adopt.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onboardingRepository,
  });

  final OnboardingRepository onboardingRepository;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isSaving = false;

  static const List<_OnboardingPageData> _pages = [
    _OnboardingPageData(
      title: 'Discover Pets',
      subtitle:
          'Explore dogs, cats, and small companions waiting for a loving home at verified local shelters.',
      primaryIcon: Icons.pets,
      accentIcon: Icons.search_rounded,
      backdropColor: AppColors.primaryLight,
      iconColor: AppColors.primary,
    ),
    _OnboardingPageData(
      title: 'Meet Your Match',
      subtitle:
          'Filter by breed, age, and personality, save your favorites, and view health and vaccination details.',
      primaryIcon: Icons.favorite_rounded,
      accentIcon: Icons.verified_rounded,
      backdropColor: AppColors.secondaryLight,
      iconColor: AppColors.secondary,
    ),
    _OnboardingPageData(
      title: 'Adopt with Love',
      subtitle:
          'Connect directly with rescue teams and give a deserving furry friend their forever family.',
      primaryIcon: Icons.home_rounded,
      accentIcon: Icons.volunteer_activism_rounded,
      backdropColor: AppColors.warningLight,
      iconColor: AppColors.primaryDark,
    ),
  ];

  bool get _isLastPage => _currentPage == _pages.length - 1;

  Future<void> _completeOnboarding() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);
    try {
      await widget.onboardingRepository.setOnboardingCompleted(true);
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _nextPage() {
    if (_isLastPage) {
      _completeOnboarding();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: _isSaving ? null : _completeOnboarding,
                      child: const Text('Skip'),
                    ),
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _pages.length,
                      onPageChanged: (index) {
                        setState(() => _currentPage = index);
                      },
                      itemBuilder: (context, index) {
                        final page = _pages[index];
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _OnboardingIllustration(page: page),
                            const SizedBox(height: AppSpacing.xl),
                            Text(
                              page.title,
                              style: textTheme.headlineMedium,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 440),
                              child: Text(
                                page.subtitle,
                                style: textTheme.bodyLarge?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_pages.length, (index) {
                      final isActive = index == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: isActive ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isActive
                              ? AppColors.primary
                              : AppColors.border,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusPill),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppButton(
                    label: _isLastPage ? 'Get Started' : 'Next',
                    icon: _isLastPage
                        ? Icons.arrow_forward_rounded
                        : Icons.navigate_next_rounded,
                    isLoading: _isSaving,
                    expand: true,
                    onPressed: _nextPage,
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

class _OnboardingIllustration extends StatelessWidget {
  const _OnboardingIllustration({required this.page});

  final _OnboardingPageData page;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 220,
      decoration: BoxDecoration(
        color: page.backdropColor,
        shape: BoxShape.circle,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            page.primaryIcon,
            size: 100,
            color: page.iconColor,
          ),
          Positioned(
            right: 26,
            bottom: 26,
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x1A000000),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                page.accentIcon,
                size: 28,
                color: page.iconColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
