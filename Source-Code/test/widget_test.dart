import 'package:material_ui/material_ui.dart';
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
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Meet Your Match'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Adopt with Love'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(await services.onboardingRepository.isOnboardingCompleted(), isTrue);

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome, Guest Adopter!'), findsOneWidget);
    expect(find.text('Featured Pets'), findsOneWidget);
    expect(find.text('Recently Added'), findsOneWidget);
    expect(find.text('Dogs'), findsOneWidget);
    expect(find.text('Cats'), findsOneWidget);
    expect(find.text('Rabbits'), findsOneWidget);
    expect(find.text('Birds'), findsOneWidget);
    expect(find.text('Milo'), findsAtLeastNWidgets(1));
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

  testWidgets('Register creates local account and navigates to Home', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({'ff_onboarding_completed': true});
    final services = ServiceLocator();

    await tester.pumpWidget(
      FurryFriendsApp(
        services: services,
        splashDelay: const Duration(milliseconds: 50),
      ),
    );

    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Register'));
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();
    expect(find.text('Create Account'), findsNWidgets(2));

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full Name'),
      'Asha Rao',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'asha@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'secret123',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Confirm Password'),
      'secret123',
    );

    await tester.ensureVisible(
      find.widgetWithText(ElevatedButton, 'Create Account'),
    );
    await tester.tap(find.widgetWithText(ElevatedButton, 'Create Account'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome, Asha Rao!'), findsOneWidget);
    final currentUser = await services.authRepository.getCurrentUser();
    expect(currentUser?.email, 'asha@example.com');
  });

  testWidgets('Login validates credentials and Forgot Password resets demo password', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({'ff_onboarding_completed': true});
    final services = ServiceLocator();

    await tester.pumpWidget(
      FurryFriendsApp(
        services: services,
        splashDelay: const Duration(milliseconds: 50),
      ),
    );

    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'demo@furryfriends.local',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'wrongpass',
    );
    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pumpAndSettle();

    expect(
      find.text('Incorrect password. Please try again.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Forgot Password?'));
    await tester.pumpAndSettle();
    expect(find.text('Reset Password'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'demo@furryfriends.local',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'New Password'),
      'newpass123',
    );
    await tester.tap(
      find.widgetWithText(ElevatedButton, 'Reset Demo Password'),
    );
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Demo password updated! You can now sign in with your new password.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Back to Sign In'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'newpass123',
    );
    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome, Demo Adopter!'), findsOneWidget);

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.text('Find your new best friend'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Demo Adopter'), findsOneWidget);

    await tester.ensureVisible(find.text('Sign Out'));
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back'), findsOneWidget);
  });

  testWidgets('Pet Listings filters, sorts, and shows empty state when none match', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({'ff_onboarding_completed': true});
    final services = ServiceLocator();

    await tester.pumpWidget(
      FurryFriendsApp(
        services: services,
        splashDelay: const Duration(milliseconds: 50),
      ),
    );

    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.text('Dogs'), findsOneWidget);
    expect(find.text('Cats'), findsOneWidget);
    expect(find.text('Rabbits'), findsOneWidget);
    expect(find.text('Birds'), findsOneWidget);

    // Filter by Dogs
    await tester.tap(find.text('Dogs'));
    await tester.pumpAndSettle();
    expect(find.text('Milo'), findsOneWidget);
    expect(find.text('Rocky'), findsOneWidget);
    expect(find.text('Luna'), findsNothing);

    // Filter by Age: Under 1 yr (leaves only Rocky)
    await tester.tap(find.text('All Ages'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Under 1 yr').last);
    await tester.pumpAndSettle();
    expect(find.text('Rocky'), findsOneWidget);
    expect(find.text('Milo'), findsNothing);

    // Search for non-existent pet -> No pets found
    await tester.enterText(
      find.widgetWithText(TextField, 'Search by name or breed...'),
      'Zebra',
    );
    await tester.pumpAndSettle();
    expect(find.text('No pets found'), findsOneWidget);

    // Reset filters restores all pets
    await tester.ensureVisible(find.text('Reset filters'));
    await tester.tap(find.text('Reset filters'));
    await tester.pumpAndSettle();
    expect(find.text('Kiwi'), findsOneWidget);

    // Switch sort to Oldest
    await tester.tap(find.text('Newest'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Oldest').last);
    await tester.pumpAndSettle();
    expect(find.text('Coco'), findsOneWidget);
  });

  testWidgets('Pet Details opens, toggles Favorites persistently, and submits Adopt Now', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({'ff_onboarding_completed': true});
    final services = ServiceLocator();

    await tester.pumpWidget(
      FurryFriendsApp(
        services: services,
        splashDelay: const Duration(milliseconds: 50),
      ),
    );

    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    // Open Milo details from Home
    await tester.ensureVisible(find.text('Milo').first);
    await tester.tap(find.text('Milo').first);
    await tester.pumpAndSettle();

    expect(find.text('About Milo'), findsOneWidget);
    expect(find.text('Adopt Now'), findsOneWidget);
    expect(find.text('Add to Favorites'), findsOneWidget);

    // Add to Favorites on Pet Details
    await tester.ensureVisible(find.text('Add to Favorites'));
    await tester.tap(find.text('Add to Favorites'));
    await tester.pumpAndSettle();
    expect(find.text('Remove from Favorites'), findsOneWidget);

    // Submit Adopt Now application & Home Suitability Questionnaire
    await tester.ensureVisible(find.text('Adopt Now'));
    await tester.tap(find.text('Adopt Now'));
    await tester.pumpAndSettle();

    expect(find.text('Apply for Milo'), findsOneWidget);
    expect(find.text('Home Suitability Questionnaire'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full Name'),
      'Guest Adopter',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Age'),
      '27',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Phone Number'),
      '9876543210',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Address'),
      'guest@furryfriends.local',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Residential Address'),
      '12 Park Street, Bengaluru',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Family & Household Details'),
      '2 adults, no other pets',
    );

    final safeCheckbox = find.byType(CheckboxListTile).first;
    await tester.ensureVisible(safeCheckbox);
    await tester.tap(safeCheckbox);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Submit Application'));
    await tester.tap(find.text('Submit Application'));
    await tester.pumpAndSettle();

    expect(find.text('Application Submitted!'), findsOneWidget);
    final apps = await services.adoptionRepository.fetchApplications();
    expect(apps.length, 1);
    expect(apps.first.petName, 'Milo');
    expect(apps.first.applicantAge, 27);
    expect(apps.first.hasSafeEnvironment, isTrue);

    await tester.tap(find.text('Back to Milo'));
    await tester.pumpAndSettle();
    expect(find.text('Application Submitted'), findsOneWidget);

    // Navigate back and check Favorites tab
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();
    expect(find.text('Saved Pets (1)'), findsOneWidget);
    expect(find.text('Milo'), findsOneWidget);

    // Simulate app restart with a fresh ServiceLocator reading persisted SharedPreferences
    final restartedServices = ServiceLocator();
    await tester.pumpWidget(
      FurryFriendsApp(
        services: restartedServices,
        splashDelay: const Duration(milliseconds: 50),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();
    expect(find.text('Saved Pets (1)'), findsOneWidget);
    expect(find.text('Milo'), findsOneWidget);
  });

  testWidgets('Application Tracking displays applications, updates status, and records notifications', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'ff_onboarding_completed': true,
      'ff_adoption_applications':
          '[{"id":"app_demo_101","petId":"pet_1","petName":"Milo","userId":"guest_user","shelterId":"shelter_1","applicantName":"Guest Adopter","applicantEmail":"guest@furryfriends.local","applicantAge":28,"applicantPhone":"9876543210","applicantAddress":"12 Park Street","petCareExperience":"Previously owned pets","familyDetails":"2 adults","homeType":"House","hasSafeEnvironment":true,"hasLandlordApproval":true,"notes":"Excited to adopt!","status":"submitted","createdAtIso":"2026-12-24T10:00:00Z"}]',
    });
    final services = ServiceLocator();

    await tester.pumpWidget(
      FurryFriendsApp(
        services: services,
        splashDelay: const Duration(milliseconds: 50),
      ),
    );

    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    // Open Profile -> My Applications
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('My Applications'));
    await tester.tap(find.text('My Applications'));
    await tester.pumpAndSettle();

    expect(find.text('Milo'), findsOneWidget);
    expect(find.text('ID: app_demo_101'), findsOneWidget);
    expect(find.text('Submitted: 2026-12-24'), findsOneWidget);
    expect(find.text('Pending'), findsOneWidget);

    // Open Application Details and simulate approval
    await tester.tap(find.text('Milo'));
    await tester.pumpAndSettle();

    expect(find.text('Application ID: app_demo_101'), findsOneWidget);
    expect(find.text('Applicant & Home Details'), findsOneWidget);

    await tester.ensureVisible(find.text('Approve'));
    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();

    expect(find.text('Approved'), findsOneWidget);

    // Go back to Applications list -> Home -> Notifications bell
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Approved'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Notifications'));
    await tester.pumpAndSettle();

    expect(find.text('Application Approved'), findsOneWidget);
    expect(
      find.text(
        'Your adoption application for Milo (app_demo_101) is now Approved.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();

    final persistedNotifications =
        await services.notificationRepository.fetchNotifications();
    expect(persistedNotifications.length, 1);
    expect(persistedNotifications.first.isRead, isTrue);

    final persistedApps = await services.adoptionRepository.fetchApplications();
    expect(persistedApps.first.status.name, 'approved');
  });

  testWidgets('Profile editing, Shelter CRUD, and Admin Dashboard work locally', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'ff_onboarding_completed': true,
      'ff_adoption_applications':
          '[{"id":"app_admin_1","petId":"pet_1","petName":"Milo","userId":"demo_user_1","shelterId":"shelter_1","applicantName":"Demo Adopter","applicantEmail":"demo@furryfriends.local","applicantAge":26,"applicantPhone":"9999988888","applicantAddress":"5 MG Road","petCareExperience":"First-time adopter","familyDetails":"2 adults","homeType":"Apartment","hasSafeEnvironment":true,"hasLandlordApproval":true,"notes":"","status":"submitted","createdAtIso":"2026-12-24T12:00:00Z"}]',
    });
    final services = ServiceLocator();

    await tester.pumpWidget(
      FurryFriendsApp(
        services: services,
        splashDelay: const Duration(milliseconds: 50),
      ),
    );

    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    // Open Profile -> verify Adoption History & edit profile
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Adoption History'), findsOneWidget);
    expect(find.text('Milo'), findsOneWidget);

    await tester.ensureVisible(find.text('Edit Profile'));
    await tester.tap(find.text('Edit Profile'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full Name'),
      'Rithanya S',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Phone Number'),
      '9876543210',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'City'),
      'Bengaluru',
    );
    await tester.ensureVisible(find.text('Save Profile'));
    await tester.tap(find.text('Save Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Rithanya S'), findsOneWidget);
    expect(find.text('9876543210'), findsOneWidget);
    expect(find.text('Bengaluru'), findsOneWidget);

    // Open Shelter Management -> Add, Edit, Delete pet
    await tester.ensureVisible(find.text('Shelter Management'));
    await tester.tap(find.text('Shelter Management'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add Pet'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Pet Name'),
      'Buddy',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Breed'),
      'Beagle',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Age (e.g. 2 yrs)'),
      '1 yr',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Location / City'),
      'Chennai',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Description'),
      'Friendly beagle puppy.',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add Pet'));
    await tester.pumpAndSettle();

    expect(find.text('Buddy'), findsOneWidget);

    // Edit Buddy -> Buddy Jr
    await tester.tap(find.byTooltip('Edit Buddy'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Pet Name'),
      'Buddy Jr',
    );
    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();

    expect(find.text('Buddy Jr'), findsOneWidget);

    // Delete Buddy Jr
    await tester.tap(find.byTooltip('Delete Buddy Jr'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ElevatedButton, 'Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Buddy Jr'), findsNothing);

    await tester.pageBack();
    await tester.pumpAndSettle();

    // Open Admin Dashboard -> verify stats and update application status
    await tester.ensureVisible(find.text('Admin Dashboard'));
    await tester.tap(find.text('Admin Dashboard'));
    await tester.pumpAndSettle();

    expect(find.text('Total Users'), findsOneWidget);
    expect(find.text('Total Pets'), findsOneWidget);
    expect(find.text('Applications'), findsOneWidget);
    expect(find.text('Manage Adoption Applications'), findsOneWidget);

    await tester.ensureVisible(find.text('Approve'));
    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();

    expect(find.text('Approved: 1'), findsOneWidget);
    final updatedApps = await services.adoptionRepository.fetchApplications();
    expect(updatedApps.first.status.name, 'approved');
  });
}
