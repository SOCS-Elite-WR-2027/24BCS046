import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'constants/app_routes.dart';
import 'constants/app_theme.dart';
import 'models/pet_model.dart';
import 'providers/pet_provider.dart';
import 'providers/shelter_provider.dart';
import 'screens/home_shell_screen.dart';
import 'screens/pet_detail_screen.dart';
import 'services/service_locator.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final services = ServiceLocator();
  runApp(FurryFriendsApp(services: services));
}

/// Root widget for FurryFriends Adopt.
class FurryFriendsApp extends StatelessWidget {
  const FurryFriendsApp({super.key, required this.services});

  final ServiceLocator services;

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
      ],
      child: MaterialApp(
        title: 'FurryFriends Adopt',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: AppRoutes.home,
        onGenerateRoute: (settings) {
          if (settings.name == AppRoutes.petDetail &&
              settings.arguments is PetModel) {
            return MaterialPageRoute<void>(
              builder: (_) =>
                  PetDetailScreen(pet: settings.arguments! as PetModel),
              settings: settings,
            );
          }
          return MaterialPageRoute<void>(
            builder: (_) => const HomeShellScreen(),
            settings: settings,
          );
        },
      ),
    );
  }
}
