import 'package:material_ui/material_ui.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../constants/app_spacing.dart';
import '../models/user_model.dart';
import '../repositories/auth_repository.dart';
import '../utils/validators.dart';
import '../widgets/app_button.dart';
import '../widgets/app_logo.dart';

/// Local sign-in screen (no Firebase yet; persists user locally).
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.authRepository,
  });

  final AuthRepository authRepository;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await _saveAndNavigate(
      UserModel(
        id: 'local_user_1',
        name: _emailController.text.trim().split('@').first,
        email: _emailController.text.trim(),
        role: UserRole.adopter,
      ),
    );
  }

  Future<void> _continueAsGuest() async {
    await _saveAndNavigate(
      const UserModel(
        id: 'guest_user',
        name: 'Guest Adopter',
        email: 'guest@furryfriends.local',
        role: UserRole.adopter,
      ),
    );
  }

  Future<void> _saveAndNavigate(UserModel user) async {
    if (_isLoading) return;
    setState(() => _isLoading = true);
    try {
      await widget.authRepository.saveCurrentUser(user);
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const AppLogo(size: 68),
                        const SizedBox(height: AppSpacing.lg),
                        Text(
                          'Welcome Back',
                          style: textTheme.titleLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          'Sign in locally to browse adoptable pets and save favorites.',
                          style: textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: Validators.email,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          validator: (v) => Validators.requiredField(
                            v,
                            fieldName: 'Password',
                          ),
                          decoration: InputDecoration(
                            labelText: 'Password',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                              tooltip: _obscurePassword
                                  ? 'Show password'
                                  : 'Hide password',
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        AppButton(
                          label: 'Sign In',
                          isLoading: _isLoading,
                          expand: true,
                          onPressed: _signIn,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        AppButton(
                          label: 'Continue as Guest',
                          variant: AppButtonVariant.secondary,
                          expand: true,
                          onPressed: _isLoading ? null : _continueAsGuest,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'Offline local mode • No cloud account required yet',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.textMuted,
                            fontSize: 12,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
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
