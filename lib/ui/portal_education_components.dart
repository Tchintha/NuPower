import 'package:flutter/material.dart';

import 'portal_design.dart';

class EducationResourceCard extends StatelessWidget {
  const EducationResourceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.items,
    required this.category,
  });

  final IconData icon;
  final String title;
  final String description;
  final String items;
  final String category;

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
          Icon(icon, size: 26, color: PortalColors.brandPrimary),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              _Tag(text: category, color: const Color(0xFF2A6FB0)),
              const SizedBox(width: 8),
              Text(
                items,
                style: const TextStyle(
                  color: PortalColors.textSoft,
                  fontSize: 12.2,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              color: PortalColors.textSoft,
              height: 1.35,
              fontSize: 12.6,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0x1A0A6C63)),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.download_rounded,
                    size: 16, color: PortalColors.brandPrimary),
                SizedBox(width: 8),
                Text(
                  'Access Resource',
                  style: TextStyle(
                    color: PortalColors.brandPrimary,
                    fontWeight: FontWeight.w800,
                    fontSize: 12.5,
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

class MiningMethodsPanel extends StatelessWidget {
  const MiningMethodsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Mining Methods Explained',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),
          SizedBox(height: 14),
          _MethodStrip(
            title: 'Open Pit Mining',
            accent: Color(0xFF0A6C63),
            description:
                'Surface extraction for shallow uranium deposits, used at Rössing and Husab mines.',
          ),
          SizedBox(height: 10),
          _MethodStrip(
            title: 'Underground Mining',
            accent: Color(0xFF2A6FB0),
            description:
                'Deep extraction through tunnels and shafts for high-grade ore bodies.',
          ),
          SizedBox(height: 10),
          _MethodStrip(
            title: 'In-Situ Recovery',
            accent: Color(0xFFE6AF2E),
            description:
                'Solution mining that dissolves uranium underground without traditional excavation.',
          ),
        ],
      ),
    );
  }
}

class LearningPathCard extends StatelessWidget {
  const LearningPathCard({
    super.key,
    required this.title,
    required this.duration,
    required this.modules,
    required this.level,
    required this.description,
    required this.topics,
  });

  final String title;
  final String duration;
  final int modules;
  final String level;
  final String description;
  final List<String> topics;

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
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w900),
                ),
              ),
              _Tag(text: level, color: const Color(0xFF2A6FB0)),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Tag(text: duration, color: PortalColors.brandPrimary),
              _Tag(text: '$modules modules', color: const Color(0xFF7A4A24)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: const TextStyle(
              color: PortalColors.textSoft,
              height: 1.35,
              fontSize: 12.6,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Topics',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          for (final topic in topics)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: PortalColors.brandPrimary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      topic,
                      style: const TextStyle(
                        color: PortalColors.textSoft,
                        height: 1.35,
                        fontSize: 12.2,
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

class CleanEnergyCard extends StatelessWidget {
  const CleanEnergyCard({
    super.key,
    required this.aspect,
    required this.contribution,
    required this.impact,
    required this.future,
  });

  final String aspect;
  final String contribution;
  final String impact;
  final String future;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FBFA),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            aspect,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          _KeyValueLine(label: 'Contribution', value: contribution),
          const SizedBox(height: 6),
          _KeyValueLine(label: 'Impact', value: impact),
          const SizedBox(height: 6),
          _KeyValueLine(label: 'Future', value: future),
        ],
      ),
    );
  }
}

class SustainabilityPracticeCard extends StatelessWidget {
  const SustainabilityPracticeCard({
    super.key,
    required this.area,
    required this.practices,
    required this.achievement,
    required this.target,
  });

  final String area;
  final List<String> practices;
  final String achievement;
  final String target;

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
            area,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          for (final practice in practices)
            _BulletLine(text: practice, color: const Color(0xFF0A6C63)),
          const SizedBox(height: 8),
          _KeyValueLine(label: 'Achievement', value: achievement),
          const SizedBox(height: 4),
          _KeyValueLine(label: 'Target', value: target),
        ],
      ),
    );
  }
}

class ImpactSummaryCard extends StatelessWidget {
  const ImpactSummaryCard({
    super.key,
    required this.category,
    required this.direct,
    required this.indirect,
    required this.development,
  });

  final String category;
  final String direct;
  final String indirect;
  final String development;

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
            category,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          _KeyValueLine(label: 'Direct', value: direct),
          const SizedBox(height: 4),
          _KeyValueLine(label: 'Indirect', value: indirect),
          const SizedBox(height: 4),
          _KeyValueLine(label: 'Development', value: development),
        ],
      ),
    );
  }
}

class AnniversaryMilestoneCard extends StatelessWidget {
  const AnniversaryMilestoneCard({
    super.key,
    required this.year,
    required this.title,
    required this.description,
    required this.significance,
    required this.country,
    required this.keyFigures,
    required this.achievements,
    required this.impactAreas,
  });

  final int year;
  final String title;
  final String description;
  final String significance;
  final String country;
  final List<String> keyFigures;
  final List<String> achievements;
  final List<String> impactAreas;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.w900),
                ),
              ),
              _Tag(text: '$year', color: PortalColors.brandPrimary),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            country,
            style: const TextStyle(
              color: PortalColors.textSoft,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: const TextStyle(
              color: PortalColors.textSoft,
              height: 1.35,
              fontSize: 12.6,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF7FAF9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              significance,
              style: const TextStyle(
                color: PortalColors.textSoft,
                height: 1.35,
                fontSize: 12.5,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text('Key Figures',
              style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final figure in keyFigures)
                _Tag(text: figure, color: const Color(0xFF2A6FB0))
            ],
          ),
          const SizedBox(height: 10),
          const Text('Achievements',
              style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          for (final item in achievements)
            _BulletLine(text: item, color: const Color(0xFF198754)),
          const SizedBox(height: 10),
          const Text('Impact Areas',
              style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final area in impactAreas)
                _Tag(text: area, color: const Color(0xFF7A4A24))
            ],
          ),
        ],
      ),
    );
  }
}

class HealthcareApplicationCard extends StatelessWidget {
  const HealthcareApplicationCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.benefits,
    required this.examples,
  });

  final IconData icon;
  final String title;
  final String description;
  final List<String> benefits;
  final List<String> examples;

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
          Row(
            children: [
              Icon(icon, color: PortalColors.brandPrimary, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w900),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
                color: PortalColors.textSoft, height: 1.35, fontSize: 12.6),
          ),
          const SizedBox(height: 10),
          const Text('Key Benefits',
              style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          for (final benefit in benefits)
            _BulletLine(text: benefit, color: const Color(0xFF198754)),
          const SizedBox(height: 10),
          const Text('Examples', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final example in examples)
                _Tag(text: example, color: const Color(0xFF2A6FB0))
            ],
          ),
        ],
      ),
    );
  }
}

class HealthcareImpactRow extends StatelessWidget {
  const HealthcareImpactRow({
    super.key,
    required this.area,
    required this.current,
    required this.solution,
    required this.impact,
    required this.timeline,
  });

  final String area;
  final String current;
  final String solution;
  final String impact;
  final String timeline;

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
          Row(
            children: [
              Expanded(
                child: Text(
                  area,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w900),
                ),
              ),
              _Tag(text: timeline, color: const Color(0xFF2A6FB0)),
            ],
          ),
          const SizedBox(height: 10),
          _KeyValueLine(label: 'Current', value: current),
          const SizedBox(height: 4),
          _KeyValueLine(label: 'Nuclear solution', value: solution),
          const SizedBox(height: 4),
          _KeyValueLine(label: 'Potential impact', value: impact),
        ],
      ),
    );
  }
}

class BenefitStatCard extends StatelessWidget {
  const BenefitStatCard({
    super.key,
    required this.value,
    required this.description,
  });

  final String value;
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: PortalColors.brandPrimary,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: PortalColors.textSoft,
              fontSize: 12.2,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11.5,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _BulletLine extends StatelessWidget {
  const _BulletLine({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: PortalColors.textSoft,
                height: 1.35,
                fontSize: 12.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KeyValueLine extends StatelessWidget {
  const _KeyValueLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          color: PortalColors.textSoft,
          fontSize: 12.4,
          height: 1.35,
        ),
        children: [
          TextSpan(
            text: '$label: ',
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          TextSpan(text: value),
        ],
      ),
    );
  }
}

class _MethodStrip extends StatelessWidget {
  const _MethodStrip({
    required this.title,
    required this.description,
    required this.accent,
  });

  final String title;
  final String description;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FBFA),
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: accent, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(
            description,
            style: const TextStyle(
              color: PortalColors.textSoft,
              height: 1.35,
              fontSize: 12.4,
            ),
          ),
        ],
      ),
    );
  }
}
