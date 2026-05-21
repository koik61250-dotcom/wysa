import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/mood_entry.dart';

class AppState extends ChangeNotifier {
  static const String _usernameKey = 'username';
  static const String _isLoggedInKey = 'isLoggedIn';
  static const String _moodEntriesKey = 'moodEntries';

  String _username = '';
  bool _isLoggedIn = false;
  final List<MoodEntry> _moodEntries = [];

  String get username => _username;
  bool get isLoggedIn => _isLoggedIn;
  List<MoodEntry> get moodEntries => List.unmodifiable(_moodEntries);

  Future<void> loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();

    _username = prefs.getString(_usernameKey) ?? '';
    _isLoggedIn = prefs.getBool(_isLoggedInKey) ?? false;

    final rawMoodEntries = prefs.getStringList(_moodEntriesKey) ?? [];
    _moodEntries
      ..clear()
      ..addAll(
        rawMoodEntries.map((raw) {
          try {
            return MoodEntry.fromJson(jsonDecode(raw) as Map<String, dynamic>);
          } catch (_) {
            return MoodEntry(
              mood: 'Neutral',
              emoji: '😐',
              note: '',
              createdAt: DateTime.now(),
            );
          }
        }),
      );

    _moodEntries.sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> login(String username) async {
    _username = username.trim();
    _isLoggedIn = true;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usernameKey, _username);
    await prefs.setBool(_isLoggedInKey, true);

    notifyListeners();
  }

  Future<void> updateUsername(String username) async {
    final cleanName = username.trim();
    if (cleanName.isEmpty) return;

    _username = cleanName;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usernameKey, _username);

    notifyListeners();
  }

  Future<void> addMoodEntry(MoodEntry entry) async {
    _moodEntries.insert(0, entry);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _moodEntriesKey,
      _moodEntries.map((entry) => jsonEncode(entry.toJson())).toList(),
    );

    notifyListeners();
  }

  Future<void> clearMoodHistory() async {
    _moodEntries.clear();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_moodEntriesKey);

    notifyListeners();
  }

  Future<void> logout() async {
    _isLoggedIn = false;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, false);

    notifyListeners();
  }
}

class AppStateProvider extends InheritedNotifier<AppState> {
  final AppState appState;

  const AppStateProvider({
    super.key,
    required this.appState,
    required super.child,
  }) : super(notifier: appState);

  static AppState of(BuildContext context, {bool listen = true}) {
    if (listen) {
      final provider = context.dependOnInheritedWidgetOfExactType<AppStateProvider>();
      assert(provider != null, 'AppStateProvider not found');
      return provider!.appState;
    }

    final element = context.getElementForInheritedWidgetOfExactType<AppStateProvider>();
    final provider = element?.widget as AppStateProvider?;
    assert(provider != null, 'AppStateProvider not found');
    return provider!.appState;
  }
}
