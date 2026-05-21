import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/state/app_state.dart';
import '../../models/mood_entry.dart';
import '../../widgets/app_button.dart';
import '../../widgets/responsive_page.dart';

class MoodTrackerScreen extends StatefulWidget {
  const MoodTrackerScreen({super.key});

  @override
  State<MoodTrackerScreen> createState() => _MoodTrackerScreenState();
}

class _MoodTrackerScreenState extends State<MoodTrackerScreen> {
  final _noteController = TextEditingController();
  String? selectedMood;
  String? selectedEmoji;
  bool _saving = false;

  final moods = const [
    _MoodOptionData(emoji: '😊', label: 'Happy'),
    _MoodOptionData(emoji: '😐', label: 'Neutral'),
    _MoodOptionData(emoji: '☹️', label: 'Sad'),
    _MoodOptionData(emoji: '😟', label: 'Anxious'),
    _MoodOptionData(emoji: '😌', label: 'Calm'),
  ];

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _saveMood() async {
    if (selectedMood == null || selectedEmoji == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select your mood first.')),
      );
      return;
    }

    setState(() => _saving = true);

    await AppStateProvider.of(context, listen: false).addMoodEntry(
      MoodEntry(
        mood: selectedMood!,
        emoji: selectedEmoji!,
        note: _noteController.text.trim(),
        createdAt: DateTime.now(),
      ),
    );

    if (!mounted) return;

    setState(() => _saving = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mood saved successfully.')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Mood Tracker'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.border),
        ),
      ),
      body: ResponsivePage(
        safeTop: false,
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(22, 26, 22, 24),
          children: [
            const Text(
              'How are you feeling?',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 9),
            const Text(
              'Choose the mood that best describes how you feel right now.',
              style: TextStyle(color: AppColors.textGrey, fontSize: 14, height: 1.35),
            ),
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxWidth < 370;
                if (compact) {
                  return Column(
                    children: [
                      for (int i = 0; i < moods.length; i++) ...[
                        _MoodOption(
                          data: moods[i],
                          selected: selectedMood == moods[i].label,
                          onTap: () {
                            setState(() {
                              selectedMood = moods[i].label;
                              selectedEmoji = moods[i].emoji;
                            });
                          },
                        ),
                        if (i != moods.length - 1) const SizedBox(height: 12),
                      ],
                    ],
                  );
                }

                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: moods.map((mood) {
                    return SizedBox(
                      width: (constraints.maxWidth - 12) / 2,
                      child: _MoodOption(
                        data: mood,
                        selected: selectedMood == mood.label,
                        onTap: () {
                          setState(() {
                            selectedMood = mood.label;
                            selectedEmoji = mood.emoji;
                          });
                        },
                      ),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _noteController,
              maxLines: 3,
              maxLength: 160,
              textInputAction: TextInputAction.newline,
              decoration: const InputDecoration(
                hintText: 'Add a short note optional',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 14),
            AppButton(
              title: _saving ? 'Saving...' : 'Save Mood',
              onPressed: _saving ? null : _saveMood,
              icon: Icons.check_rounded,
            ),
          ],
        ),
      ),
    );
  }
}

class _MoodOptionData {
  final String emoji;
  final String label;

  const _MoodOptionData({
    required this.emoji,
    required this.label,
  });
}

class _MoodOption extends StatelessWidget {
  final _MoodOptionData data;
  final bool selected;
  final VoidCallback onTap;

  const _MoodOption({
    required this.data,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        decoration: BoxDecoration(
          color: selected ? AppColors.wysaPurple : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: selected ? AppColors.wysaPurple : AppColors.border),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.wysaPurple.withOpacity(.25),
                    blurRadius: 14,
                    offset: const Offset(0, 8),
                  )
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(data.emoji, style: const TextStyle(fontSize: 25)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                data.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: selected ? Colors.white : AppColors.textDark,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
