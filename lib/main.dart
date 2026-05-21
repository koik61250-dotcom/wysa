import 'package:flutter/material.dart';
import 'core/router/app_router.dart';
import 'core/state/app_state.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final appState = AppState();
  await appState.loadFromStorage();

  runApp(WysaApp(appState: appState));
}

class WysaApp extends StatelessWidget {
  final AppState appState;

  const WysaApp({
    super.key,
    required this.appState,
  });

  @override
  Widget build(BuildContext context) {
    return AppStateProvider(
      appState: appState,
      child: MaterialApp(
        title: 'WYSA Wellness',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: appState.isLoggedIn ? AppRouter.main : AppRouter.login,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
