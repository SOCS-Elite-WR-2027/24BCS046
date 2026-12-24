import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:furry_friends_adopt/main.dart';
import 'package:furry_friends_adopt/services/service_locator.dart';

void main() {
  testWidgets('FurryFriendsApp renders home shell and sample pets', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final services = ServiceLocator();

    await tester.pumpWidget(FurryFriendsApp(services: services));
    await tester.pumpAndSettle();

    expect(find.text('FurryFriends Adopt'), findsOneWidget);
    expect(find.text('Find your new best friend'), findsOneWidget);
    expect(find.text('Milo'), findsOneWidget);
  });
}
