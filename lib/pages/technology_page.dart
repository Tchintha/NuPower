import 'package:flutter/material.dart';

import '../ui/portal_components.dart';
import '../ui/portal_design.dart';
import '../ui/fpu_components.dart';

class TechnologyPage extends StatelessWidget {
  const TechnologyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration:
            const BoxDecoration(gradient: PortalGradients.pageBackground),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: PortalGradients.brand,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Technology and AI in Uranium Mining',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'A mobile-native view of automation, digital systems, and AI-driven safety improvements across Namibia\'s uranium sector.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.92),
                          height: 1.45,
                        ),
                  ),
                  const SizedBox(height: 16),
                  const Row(
                    children: [
                      Expanded(
                        child: _TechStatCard(
                          value: '6',
                          label: 'core technology themes',
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: _TechStatCard(
                          value: '4',
                          label: 'future AI pathways',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const PortalStatusNotice(
              text:
                  'This page mirrors the website\'s technology and AI content in a mobile-friendly layout.',
            ),
            const SizedBox(height: 18),
            Text(
              'Advanced Technology Stack',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            const _TechCardGrid(),
            const SizedBox(height: 18),
            Text(
              'AI Applications',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            const _AiSectionCard(
              title: 'Exploration and Geological Analysis',
              description:
                  'Satellite imagery and geological models can accelerate deposit identification and improve confidence in early-stage planning.',
              bullets: [
                'Satellite image classification',
                'Geological data processing',
                'Faster prospect targeting',
              ],
            ),
            const SizedBox(height: 12),
            const _AiSectionCard(
              title: 'Operations and Maintenance',
              description:
                  'Predictive models help keep equipment online, reduce downtime, and support safer remote operations across the mine site.',
              bullets: [
                'Predictive maintenance alerts',
                'Autonomous haulage support',
                'Process optimization dashboards',
              ],
            ),
            const SizedBox(height: 12),
            const _AiSectionCard(
              title: 'Safety and Monitoring',
              description:
                  'AI-assisted monitoring can flag radiation, environmental, and worker-safety issues before they become incidents.',
              bullets: [
                'Real-time hazard detection',
                'Environmental anomaly tracking',
                'Automated safety responses',
              ],
            ),
            const SizedBox(height: 18),
            Text(
              'Floating Nuclear Power Units (FPUs)',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 12),
            const _AiSectionCard(
              title: 'Next-Generation Energy Infrastructure',
              description:
                  'Floating Nuclear Power Units represent a strategic investment in Namibia\'s energy future. FPUs offer flexible, sustainable energy production along the coast while minimizing land-use impact.',
              bullets: [
                'Modular deployable systems (SMR: 70 MW, Floating NPP: 500+ MW)',
                'Integrated decision-support simulation for deployment planning',
                'Geological safety analysis and risk assessment',
                'Multi-dimensional impact evaluation: economic, environmental, geological',
              ],
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Navigate to FPU Simulator from the main navigation bar'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0A6C63), Color(0xFF0D9488)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.power_settings_new_rounded, color: Colors.white, size: 24),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Explore FPU Deployment Scenarios',
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 20),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Run interactive simulations to analyze FPU deployment across Namibia\'s coastal zones. Evaluate geological safety, energy production, economic impact, and environmental considerations.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            const SizedBox(height: 12),
            const _RoadmapCard(
              title: 'Digital twins and automation',
              timeline: '2025-2027',
              description:
                  'Virtual replicas of mining operations can simulate process changes before they are rolled out in the field.',
            ),
            const SizedBox(height: 10),
            const _RoadmapCard(
              title: 'AI robotics and supply-chain visibility',
              timeline: '2026-2030',
              description:
                  'Robotic systems and traceability tools improve precision, accountability, and material tracking.',
            ),
            const SizedBox(height: 10),
            const _RoadmapCard(
              title: 'Quantum optimization and advanced analytics',
              timeline: '2030-2035',
              description:
                  'Longer-term research focuses on solving complex scheduling and resource allocation problems.',
            ),
            const SizedBox(height: 18),
            Text(
              'What Is Missing',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            const _GapCard(
              title: 'Infrastructure and skills',
              items: [
                'Reliable data infrastructure in remote locations',
                'Specialist AI and nuclear engineering skills',
                'Long-term investment in R&D and partnerships',
              ],
            ),
            const SizedBox(height: 10),
            const _GapCard(
              title: 'Governance and adoption',
              items: [
                'Security and compliance controls for digital systems',
                'Clear adoption pathways for mine operators',
                'Structured technology transfer agreements',
              ],
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Strategy report download is available on the web version.',
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.download_rounded),
              label: const Text('Download Strategy Report'),
            ),
          ],
        ),
      ),
    );
  }
}

class _TechCardGrid extends StatelessWidget {
  const _TechCardGrid();

  @override
  Widget build(BuildContext context) {
    final cards = [
      (
        Icons.precision_manufacturing_rounded,
        'Autonomous mining systems',
        'Haul trucks, drilling, and remote equipment control improve safety and consistency.'
      ),
      (
        Icons.sensors_rounded,
        'IoT and sensor networks',
        'Connected sensors provide live data for equipment health, environmental monitoring, and worker awareness.'
      ),
      (
        Icons.science_rounded,
        'Advanced processing',
        'Modern ore sorting and hydrometallurgy support higher recovery rates and better quality control.'
      ),
      (
        Icons.travel_explore_rounded,
        'Digital twins',
        'Virtual replicas of the mine help teams test scenarios and optimize planning before action.'
      ),
      (
        Icons.solar_power_rounded,
        'Renewable integration',
        'Solar, wind, and storage reduce emissions while supporting lower operational costs.'
      ),
      (
        Icons.security_rounded,
        'Cybersecurity',
        'Digital mine systems need strong data protection, monitoring, and resilience controls.'
      ),
    ];

    return StaggeredListAnimation(
      itemDelay: const Duration(milliseconds: 80),
      duration: const Duration(milliseconds: 500),
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cards.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.88,
          ),
          itemBuilder: (context, index) {
            final card = cards[index];
            return InteractiveCard(
              elevation: 6,
              backgroundColor: Colors.white,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Explore ${card.$2}'),
                    duration: const Duration(milliseconds: 800),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: PortalGradients.featureIcon,
                    ),
                    child: Icon(card.$1, color: Colors.white, size: 20),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    card.$2,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Expanded(
                    child: Text(
                      card.$3,
                      style: const TextStyle(
                        color: PortalColors.textSoft,
                        fontSize: 12,
                        height: 1.3,
                      ),
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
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

class _TechStatCard extends StatelessWidget {
  const _TechStatCard({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0x1FFFFFFF),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12.5,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _AiSectionCard extends StatelessWidget {
  const _AiSectionCard({
    required this.title,
    required this.description,
    required this.bullets,
  });

  final String title;
  final String description;
  final List<String> bullets;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              color: PortalColors.textSoft,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 10),
          for (final bullet in bullets)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: PortalColors.brandPrimary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      bullet,
                      style: const TextStyle(
                        color: PortalColors.textSoft,
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _RoadmapCard extends StatelessWidget {
  const _RoadmapCard({
    required this.title,
    required this.timeline,
    required this.description,
  });

  final String title;
  final String timeline;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFE6F4F1),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              timeline,
              style: const TextStyle(
                color: PortalColors.brandPrimary,
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: const TextStyle(
                    color: PortalColors.textSoft,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GapCard extends StatelessWidget {
  const _GapCard({required this.title, required this.items});

  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: PortalColors.brandPrimary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        color: PortalColors.textSoft,
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
