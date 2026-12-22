import 'package:flutter_test/flutter_test.dart';

import 'package:furryfriends/app.dart';

void main() {
  testWidgets('FurryFriends app shell renders four navigation tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FurryFriendsApp());

    expect(find.text('Find Your Forever Friend'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Pets'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
