import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/constants/app_colors.dart';
import '../../core/state/app_state.dart';
import '../../models/mood_entry.dart';
import '../../widgets/responsive_page.dart';

class MoodHistoryScreen extends StatelessWidget {
  const MoodHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);

    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final moods = appState.moodEntries;

        return ResponsivePage(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 28, 22, 24),
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Mood History',
                      style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
                    ),
                  ),
                  if (moods.isNotEmpty)
                    IconButton(
                      tooltip: 'Clear history',
                      onPressed: () => _confirmClear(context),
                      icon: const Icon(Icons.delete_outline, color: AppColors.danger),
                    ),
                ],
              ),
              const SizedBox(height: 7),
              const Text(
                'Track your emotional journey',
                style: TextStyle(color: AppColors.textGrey, fontSize: 14),
              ),
              const SizedBox(height: 28),
              if (moods.isEmpty)
                const _EmptyMoodHistory()
              else
                ...moods.map((entry) => _MoodHistoryCard(entry: entry)),
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmClear(BuildContext context) async {
    final appState = AppStateProvider.of(context, listen: false);

    final shouldClear = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Clear mood history?'),
          content: const Text('This will remove all saved mood entries from this device.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Clear'),
            ),
          ],
        );
      },
    );

    if (shouldClear == true) {
      await appState.clearMoodHistory();
    }
  }
}

class _EmptyMoodHistory extends StatelessWidget {
  const _EmptyMoodHistory();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 34, 20, 34),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.history_rounded, size: 42, color: AppColors.textGrey),
          SizedBox(height: 12),
          Text(
            'No mood entries yet',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
          ),
          SizedBox(height: 6),
          Text(
            'Your saved moods will appear here.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textGrey, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _MoodHistoryCard extends StatelessWidget {
  final MoodEntry entry;

  const _MoodHistoryCard({
    required this.entry,
  });

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('dd/MM/yyyy, hh:mm a').format(entry.createdAt);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: Color(0xFFF2E9FF),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(entry.emoji, style: const TextStyle(fontSize: 24)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.mood,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: const TextStyle(color: AppColors.textGrey, fontSize: 13),
                ),
                if (entry.note.trim().isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    entry.note,
                    style: const TextStyle(fontSize: 13, height: 1.35),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
