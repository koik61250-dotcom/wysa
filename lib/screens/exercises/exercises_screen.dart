import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/responsive_page.dart';

class ExercisesScreen extends StatelessWidget {
  const ExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const breathingSteps = [
      'Find a comfortable seated position',
      'Close your eyes or soften your gaze',
      'Breathe in slowly through your nose for 4 counts',
      'Hold your breath for 4 counts',
      'Exhale slowly through your mouth for 6 counts',
      'Repeat this cycle 5-10 times',
      'Notice how you feel afterwards',
    ];

    const meditationSteps = [
      'Sit comfortably with your back straight',
      'Rest your hands gently on your lap',
      'Focus on your natural breathing',
      'Bring your mind back when it wanders',
      'Continue for 5 minutes',
    ];

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Wellness Exercises'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.border),
        ),
      ),
      body: ResponsivePage(
        safeTop: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
          children: const [
            _ExerciseCard(
              title: 'Deep Breathing Exercise',
              icon: Icons.air_rounded,
              color: AppColors.teal,
              steps: breathingSteps,
            ),
            SizedBox(height: 22),
            _ExerciseCard(
              title: 'Simple Meditation',
              icon: Icons.auto_awesome_rounded,
              color: AppColors.wysaPurple,
              steps: meditationSteps,
            ),
          ],
        ),
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final List<String> steps;

  const _ExerciseCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(14),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            color: color,
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
            child: Row(
              children: [
                Container(
                  height: 52,
                  width: 52,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.18),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(icon, color: Colors.white, size: 30),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      height: 1.12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
            child: Column(
              children: List.generate(
                steps.length,
                (index) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 13,
                        backgroundColor: const Color(0xFFF0F2F5),
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textGrey,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Text(
                          steps[index],
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.35,
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
