import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:furry_friends_adopt/main.dart';
import 'package:furry_friends_adopt/services/service_locator.dart';

void main() {
  testWidgets('Splash navigates to Onboarding, completes flow, and opens Login',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final services = ServiceLocator();

    await tester.pumpWidget(
      FurryFriendsApp(
        services: services,
        splashDelay: const Duration(milliseconds: 50),
      ),
    );

    expect(find.text('FurryFriends Adopt'), findsOneWidget);
    expect(find.text('Find Your Forever Friend'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    expect(find.text('Discover Pets'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Meet Your Match'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Adopt with Love'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(await services.onboardingRepository.isOnboardingCompleted(), isTrue);

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    expect(find.text('Find your new best friend'), findsOneWidget);
    expect(find.text('Milo'), findsOneWidget);
  });

  testWidgets('Skip on Onboarding persists completion and opens Login', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final services = ServiceLocator();

    await tester.pumpWidget(
      FurryFriendsApp(
        services: services,
        splashDelay: const Duration(milliseconds: 50),
      ),
    );

    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(await services.onboardingRepository.isOnboardingCompleted(), isTrue);
  });
}
