import 'package:flutter/material.dart';

import '../ui/portal_components.dart';
import '../ui/portal_design.dart';

class KidsPage extends StatelessWidget {
  const KidsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration:
            const BoxDecoration(gradient: PortalGradients.pageBackground),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/kids-uranium.jpg',
                    height: 210,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    height: 210,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xAA0A1D24), Color(0x88254B4F)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0x330A6C63),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: const Color(0x5515A085),
                              ),
                            ),
                            child: const Text(
                              'For Young Scientists',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Fun, short learning blocks introduce uranium science with simple explanations, playful visuals, and quick wins.',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.92),
                                  height: 1.45,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const PortalStatusNotice(
              text:
                  'This page keeps the kid-friendly tone of the website while staying easy to tap and read on mobile.',
            ),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/young-scientist.jpg',
                    height: 170,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    height: 170,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0x55132A2E), Color(0xAA132A2E)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Text(
                            'Young Scientist Spotlight',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'The website uses bright story-style visuals. The mobile app now carries one of those hero images too.',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.9),
                                  height: 1.35,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Learn While You Play',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            const _KidStepsCard(),
            const SizedBox(height: 18),
            Text(
              'Playful Activities',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            const _KidActivityGrid(),
            const SizedBox(height: 18),
            Text(
              'Scientist Badges',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            const _BadgeBoard(),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0x1A0A6C63)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Parents and Teachers',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'The learning flow is intentionally short, clear, and age appropriate. It is designed to support STEM learning, curiosity, and safe science discussion.',
                    style: TextStyle(
                      color: PortalColors.textSoft,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Kids Adventure is available from the app menu.',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.explore_rounded),
                    label: const Text('Open Adventure Notes'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KidStepsCard extends StatelessWidget {
  const _KidStepsCard();

  @override
  Widget build(BuildContext context) {
    final steps = [
      (
        '1',
        'Safe learning',
        'Age-appropriate explainers and clear science facts.'
      ),
      ('2', 'Interactive fun', 'Games and puzzles make the learning active.'),
      ('3', 'Earn badges', 'Small wins keep the adventure moving forward.'),
    ];

    return InteractiveCard(
      elevation: 6,
      backgroundColor: Colors.white,
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          for (int i = 0; i < steps.length; i++)
            Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        gradient: PortalGradients.brand,
                        borderRadius: BorderRadius.circular(999),
                        boxShadow: PortalShadows.mediumList,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        steps[i].$1,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            steps[i].$2,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            steps[i].$3,
                            style: const TextStyle(
                              color: PortalColors.textSoft,
                              height: 1.35,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (i < steps.length - 1) ...[
                  const SizedBox(height: 12),
                  Container(
                    height: 1,
                    color: const Color(0x1A0A6C63),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  const SizedBox(height: 4),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _KidActivityGrid extends StatelessWidget {
  const _KidActivityGrid();

  @override
  Widget build(BuildContext context) {
    final activities = [
      (
        Icons.videogame_asset_rounded,
        'Science games',
        'Simple play loops that introduce uranium basics and mine safety.'
      ),
      (
        Icons.extension_rounded,
        'Puzzles',
        'Pattern matching and sorting activities for younger learners.'
      ),
      (
        Icons.play_circle_rounded,
        'Short stories',
        'Quick narratives about clean energy, exploration, and care for the earth.'
      ),
    ];

    return StaggeredListAnimation(
      itemDelay: const Duration(milliseconds: 100),
      duration: const Duration(milliseconds: 500),
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: activities.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            mainAxisSpacing: 12,
            childAspectRatio: 2.25,
          ),
          itemBuilder: (context, index) {
            final activity = activities[index];
            return InteractiveCard(
              elevation: 6,
              backgroundColor: Colors.white,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Explore ${activity.$2}'),
                    duration: const Duration(milliseconds: 800),
                  ),
                );
              },
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: PortalGradients.featureIcon,
                    ),
                    child: Icon(activity.$1, color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          activity.$2,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          activity.$3,
                          style: const TextStyle(
                            color: PortalColors.textSoft,
                            fontSize: 12.5,
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _BadgeBoard extends StatelessWidget {
  const _BadgeBoard();

  @override
  Widget build(BuildContext context) {
    final badges = [
      ('Young Scientist', 'Learning curious facts about atoms and energy.'),
      ('Mine Explorer', 'Understanding how uranium is found and handled.'),
      ('Earth Protector', 'Connecting clean energy with environmental care.'),
    ];

    return StaggeredListAnimation(
      itemDelay: const Duration(milliseconds: 80),
      duration: const Duration(milliseconds: 500),
      children: [
        Column(
          children: [
            for (final badge in badges)
              InteractiveCard(
                elevation: 6,
                backgroundColor: Colors.white,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${badge.$1} unlocked!'),
                      duration: const Duration(milliseconds: 800),
                    ),
                  );
                },
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            PortalColors.brandPrimary,
                            PortalColors.brandAccent,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.star_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            badge.$1,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            badge.$2,
                            style: const TextStyle(
                              color: PortalColors.textSoft,
                              fontSize: 12.5,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
