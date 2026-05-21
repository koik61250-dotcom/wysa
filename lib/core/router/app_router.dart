import 'package:flutter/material.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/home/main_navigation.dart';
import '../../screens/chat/chat_screen.dart';
import '../../screens/mood/mood_tracker_screen.dart';
import '../../screens/exercises/exercises_screen.dart';

class AppRouter {
  static const String login = '/login';
  static const String main = '/main';
  static const String chat = '/chat';
  static const String moodTracker = '/mood-tracker';
  static const String exercises = '/exercises';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case main:
        return MaterialPageRoute(builder: (_) => const MainNavigation());
      case chat:
        return MaterialPageRoute(builder: (_) => const ChatScreen());
      case moodTracker:
        return MaterialPageRoute(builder: (_) => const MoodTrackerScreen());
      case exercises:
        return MaterialPageRoute(builder: (_) => const ExercisesScreen());
      default:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
    }
  }
}
