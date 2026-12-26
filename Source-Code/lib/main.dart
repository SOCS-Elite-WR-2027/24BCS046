import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'constants/app_routes.dart';
import 'constants/app_theme.dart';
import 'models/adoption_application_model.dart';
import 'models/pet_model.dart';
import 'providers/adoption_provider.dart';
import 'providers/notification_provider.dart';
import 'providers/pet_provider.dart';
import 'providers/shelter_provider.dart';
import 'providers/user_provider.dart';
import 'screens/admin_dashboard_screen.dart';
import 'screens/adoption_application_screen.dart';
import 'screens/application_detail_screen.dart';
import 'screens/applications_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/home_shell_screen.dart';
import 'screens/login_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/pet_detail_screen.dart';
import 'screens/register_screen.dart';
import 'screens/shelter_management_screen.dart';
import 'screens/shelters_screen.dart';
import 'screens/splash_screen.dart';
import 'services/service_locator.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final services = ServiceLocator();
  runApp(FurryFriendsApp(services: services));
}

/// Root widget for FurryFriends Adopt.
class FurryFriendsApp extends StatelessWidget {
  const FurryFriendsApp({
    super.key,
    required this.services,
    this.splashDelay = const Duration(milliseconds: 1600),
  });

  final ServiceLocator services;
  final Duration splashDelay;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PetProvider(services.petRepository)..loadInitialData(),
        ),
        ChangeNotifierProvider(
          create: (_) =>
              ShelterProvider(services.shelterRepository)..loadShelters(),
        ),
        ChangeNotifierProvider(
          create: (_) => UserProvider(services.authRepository)..loadUser(),
        ),
        ChangeNotifierProvider(
          create: (_) => NotificationProvider(services.notificationRepository)
            ..loadNotifications(),
        ),
        ChangeNotifierProvider(
          create: (ctx) => AdoptionProvider(
            services.adoptionRepository,
            ctx.read<NotificationProvider>(),
          )..loadApplications(),
        ),
      ],
      child: MaterialApp(
        title: 'FurryFriends Adopt',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: AppRoutes.splash,
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case AppRoutes.onboarding:
              return MaterialPageRoute<void>(
                builder: (_) => OnboardingScreen(
                  onboardingRepository: services.onboardingRepository,
                ),
                settings: settings,
              );
            case AppRoutes.login:
              return MaterialPageRoute<void>(
                builder: (_) => LoginScreen(
                  authRepository: services.authRepository,
                ),
                settings: settings,
              );
            case AppRoutes.register:
              return MaterialPageRoute<void>(
                builder: (_) => RegisterScreen(
                  authRepository: services.authRepository,
                ),
                settings: settings,
              );
            case AppRoutes.forgotPassword:
              return MaterialPageRoute<void>(
                builder: (_) => ForgotPasswordScreen(
                  authRepository: services.authRepository,
                ),
                settings: settings,
              );
            case AppRoutes.home:
              return MaterialPageRoute<void>(
                builder: (_) => const HomeShellScreen(),
                settings: settings,
              );
            case AppRoutes.petDetail:
              if (settings.arguments is PetModel) {
                return MaterialPageRoute<void>(
                  builder: (_) => PetDetailScreen(
                    pet: settings.arguments! as PetModel,
                    adoptionRepository: services.adoptionRepository,
                  ),
                  settings: settings,
                );
              }
              return MaterialPageRoute<void>(
                builder: (_) => const HomeShellScreen(),
                settings: settings,
              );
            case AppRoutes.applyAdoption:
              if (settings.arguments is PetModel) {
                return MaterialPageRoute<bool>(
                  builder: (_) => AdoptionApplicationScreen(
                    pet: settings.arguments! as PetModel,
                    adoptionRepository: services.adoptionRepository,
                  ),
                  settings: settings,
                );
              }
              return MaterialPageRoute<void>(
                builder: (_) => const HomeShellScreen(),
                settings: settings,
              );
            case AppRoutes.applications:
              return MaterialPageRoute<void>(
                builder: (_) => const ApplicationsScreen(),
                settings: settings,
              );
            case AppRoutes.applicationDetail:
              if (settings.arguments is AdoptionApplicationModel) {
                return MaterialPageRoute<void>(
                  builder: (_) => ApplicationDetailScreen(
                    application: settings.arguments! as AdoptionApplicationModel,
                  ),
                  settings: settings,
                );
              }
              return MaterialPageRoute<void>(
                builder: (_) => const ApplicationsScreen(),
                settings: settings,
              );
            case AppRoutes.notifications:
              return MaterialPageRoute<void>(
                builder: (_) => const NotificationsScreen(),
                settings: settings,
              );
            case AppRoutes.editProfile:
              return MaterialPageRoute<void>(
                builder: (_) => const EditProfileScreen(),
                settings: settings,
              );
            case AppRoutes.shelters:
              return MaterialPageRoute<void>(
                builder: (_) => const SheltersScreen(),
                settings: settings,
              );
            case AppRoutes.shelterManagement:
              return MaterialPageRoute<void>(
                builder: (_) => const ShelterManagementScreen(),
                settings: settings,
              );
            case AppRoutes.adminDashboard:
              return MaterialPageRoute<void>(
                builder: (_) => const AdminDashboardScreen(),
                settings: settings,
              );
            case AppRoutes.splash:
            default:
              return MaterialPageRoute<void>(
                builder: (_) => SplashScreen(
                  onboardingRepository: services.onboardingRepository,
                  authRepository: services.authRepository,
                  delay: splashDelay,
                ),
                settings: settings,
              );
          }
        },
      ),
    );
  }
}
