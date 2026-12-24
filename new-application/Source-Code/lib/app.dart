import 'package:flutter/material.dart';

import 'data/app_state.dart';
import 'screens/home_shell.dart';
import 'theme/app_theme.dart';

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({super.key, required AppState state, required super.child}) : super(notifier: state);
  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppStateScope>()!.notifier!;
}

class FurryFriendsApp extends StatefulWidget {
  const FurryFriendsApp({super.key});
  @override
  State<FurryFriendsApp> createState() => _FurryFriendsAppState();
}

class _FurryFriendsAppState extends State<FurryFriendsApp> {
  final AppState _state = AppState();

  @override
  void initState() {
    super.initState();
    _state.load();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      state: _state,
      child: MaterialApp(
        title: 'FurryFriends',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system,
        home: const HomeShell(),
      ),
    );
  }
}
