import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/router/app_router.dart';
import '../../core/state/app_state.dart';
import '../../widgets/responsive_page.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onOpenMoodHistory;

  const HomeScreen({
    super.key,
    required this.onOpenMoodHistory,
  });

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);

    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        return ResponsivePage(
          padding: EdgeInsets.zero,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final compact = width < 380;
              final sidePadding = compact ? 18.0 : 24.0;

              return Container(
                color: Colors.white,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFFF5F6FA),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(34),
                      topRight: Radius.circular(34),
                    ),
                  ),
                  child: ListView(
                    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: EdgeInsets.fromLTRB(sidePadding, 22, sidePadding, 24),
                    children: [
                      _Header(username: appState.username),
                      SizedBox(height: compact ? 22 : 26),
                      const _StatsSection(),
                      SizedBox(height: compact ? 20 : 24),
                      const _DailyTipCard(),
                      SizedBox(height: compact ? 26 : 30),
                      const _SectionHeading(
                        icon: Icons.auto_awesome_outlined,
                        title: 'Quick Actions',
                      ),
                      SizedBox(height: compact ? 16 : 18),
                      const _QuickActionsSection(),
                      SizedBox(height: compact ? 26 : 30),
                      _ProgressHeader(onOpenMoodHistory: onOpenMoodHistory),
                      const SizedBox(height: 16),
                      const _ProgressItem(
                        icon: Icons.local_fire_department_outlined,
                        iconColor: Color(0xFF24B35A),
                        iconBg: Color(0xFFEAF7EF),
                        title: '7 Day Streak!',
                        subtitle: 'Keep it going',
                        trailingEmoji: '🔥',
                      ),
                      const SizedBox(height: 16),
                      const _ProgressItem(
                        icon: Icons.monitor_heart_outlined,
                        iconColor: Color(0xFF2F6BE8),
                        iconBg: Color(0xFFEEF3FF),
                        title: '5 Breathing Exercises',
                        subtitle: 'This week',
                        trailingEmoji: '✨',
                      ),
                      const SizedBox(height: 16),
                      const _ProgressItem(
                        icon: Icons.chat_bubble_outline_rounded,
                        iconColor: Color(0xFFA234F0),
                        iconBg: Color(0xFFF4EDFF),
                        title: '3 Chat Sessions',
                        subtitle: 'Today',
                        trailingEmoji: '💬',
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  final String username;

  const _Header({required this.username});

  @override
  Widget build(BuildContext context) {
    final displayName = username.trim().isEmpty ? 'User' : username.trim();

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 360;
        final logoSize = compact ? 72.0 : 86.0;
        final innerLogoSize = compact ? 46.0 : 56.0;
        final nameSize = compact ? 29.0 : 34.0;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '👋 Good Morning',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: const Color(0xFF7B8394),
                        fontSize: compact ? 14 : 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 12),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        displayName,
                        maxLines: 1,
                        style: TextStyle(
                          color: const Color(0xFF111B3B),
                          fontSize: nameSize,
                          fontWeight: FontWeight.w800,
                          height: 1.0,
                          letterSpacing: -0.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              height: logoSize,
              width: logoSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFF1F1F4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: ClipOval(
                  child: Container(
                    height: innerLogoSize,
                    width: innerLogoSize,
                    color: const Color(0xFFF3F3F6),
                    child: Image.asset(
                      AppAssets.wysaLogo,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) {
                        return const Icon(
                          Icons.smart_toy_outlined,
                          color: AppColors.wysaTeal,
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _StatsSection extends StatelessWidget {
  const _StatsSection();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _StatCard(
            gradient: [Color(0xFF47A4F4), Color(0xFF2D8FE7)],
            icon: Icons.monitor_heart_outlined,
            value: '0',
            label: 'Day Streak',
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            gradient: [Color(0xFF46E77A), Color(0xFF22CC62)],
            icon: Icons.gps_fixed_rounded,
            value: '12',
            label: 'Sessions',
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            gradient: [Color(0xFFB24EF4), Color(0xFF933EEF)],
            icon: Icons.auto_awesome_outlined,
            value: '5',
            label: 'Achievements',
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            gradient: [Color(0xFFF565B2), Color(0xFFF04E9A)],
            icon: Icons.trending_up_rounded,
            value: '85%',
            label: 'Positive Days',
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final List<Color> gradient;
  final IconData icon;
  final String value;
  final String label;

  const _StatCard({
    required this.gradient,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 0.76,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cardWidth = constraints.maxWidth;
          final cardHeight = constraints.maxHeight;
          final designWidth = 88.0;
          final designHeight = 116.0;

          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: gradient,
              ),
              boxShadow: [
                BoxShadow(
                  color: gradient.last.withOpacity(.25),
                  blurRadius: 14,
                  offset: const Offset(0, 7),
                ),
              ],
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: designWidth,
                height: designHeight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, color: Colors.white, size: 22),
                    const Spacer(),
                    Text(
                      value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.w500,
                        height: .95,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DailyTipCard extends StatelessWidget {
  const _DailyTipCard();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 360;

        return Container(
          padding: EdgeInsets.fromLTRB(
            compact ? 18 : 22,
            compact ? 18 : 22,
            compact ? 18 : 22,
            compact ? 18 : 22,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Color(0xFFFFC51B),
                Color(0xFFFFB100),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFFB100).withOpacity(.28),
                blurRadius: 14,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: Row(
            children: [
              Text('☀️', style: TextStyle(fontSize: compact ? 24 : 28)),
              SizedBox(width: compact ? 10 : 14),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: compact ? 270 : 330,
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Daily Wellness Tip',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            height: 1.1,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Connect with a friend or loved one',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final IconData icon;
  final String title;

  const _SectionHeading({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.auto_awesome_outlined, color: Color(0xFF374055), size: 26),
        const SizedBox(width: 10),
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              title,
              style: const TextStyle(
                color: Color(0xFF111B3B),
                fontSize: 26,
                fontWeight: FontWeight.w800,
                height: 1.0,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _QuickActionsSection extends StatelessWidget {
  const _QuickActionsSection();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _QuickActionCard(
            data: _QuickActionData(
              icon: Icons.chat_bubble_outline_rounded,
              bgColor: Color(0xFF429FF2),
              title: 'Talk to\nWYSA',
              subtitle: 'Get instant\nsupport and\nguidance',
              route: AppRouter.chat,
            ),
          ),
        ),
        SizedBox(width: 14),
        Expanded(
          child: _QuickActionCard(
            data: _QuickActionData(
              icon: Icons.favorite_border_rounded,
              bgColor: Color(0xFFEB69B1),
              title: 'Log Your\nMood',
              subtitle: "Track how\nyou're\nfeeling today",
              route: AppRouter.moodTracker,
            ),
          ),
        ),
        SizedBox(width: 14),
        Expanded(
          child: _QuickActionCard(
            data: _QuickActionData(
              icon: Icons.access_time_rounded,
              bgColor: Color(0xFFA449EF),
              title: 'Start\nExercise',
              subtitle: 'Practice\nmindfulness\ntechniques',
              route: AppRouter.exercises,
            ),
          ),
        ),
      ],
    );
  }
}

class _QuickActionData {
  final IconData icon;
  final Color bgColor;
  final String title;
  final String subtitle;
  final String route;

  const _QuickActionData({
    required this.icon,
    required this.bgColor,
    required this.title,
    required this.subtitle,
    required this.route,
  });
}

class _QuickActionCard extends StatelessWidget {
  final _QuickActionData data;

  const _QuickActionCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () => Navigator.pushNamed(context, data.route),
      child: AspectRatio(
        aspectRatio: 0.58,
        child: Container(
          padding: const EdgeInsets.fromLTRB(10, 14, 10, 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: 118,
              height: 198,
              child: Column(
                children: [
                  Container(
                    height: 74,
                    width: 74,
                    decoration: BoxDecoration(
                      color: data.bgColor,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Icon(data.icon, color: Colors.white, size: 40),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    data.title,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF121A38),
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: Text(
                      data.subtitle,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF6E7585),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1.25,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressHeader extends StatelessWidget {
  final VoidCallback onOpenMoodHistory;

  const _ProgressHeader({
    required this.onOpenMoodHistory,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.trending_up_rounded, color: Color(0xFF41495D), size: 28),
        const SizedBox(width: 10),
        const Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              'Your Progress',
              style: TextStyle(
                color: Color(0xFF111B3B),
                fontSize: 26,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        TextButton(
          onPressed: onOpenMoodHistory,
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFF61A7F0),
            padding: EdgeInsets.zero,
            minimumSize: const Size(64, 40),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text(
            'View All',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _ProgressItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String subtitle;
  final String trailingEmoji;

  const _ProgressItem({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.trailingEmoji,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 72,
            width: 72,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Icon(icon, color: iconColor, size: 34),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: 220,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF121A38),
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF6E7585),
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            trailingEmoji,
            style: const TextStyle(fontSize: 30),
          ),
        ],
      ),
    );
  }
}
