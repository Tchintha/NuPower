import 'package:flutter/material.dart';

import '../ui/portal_design.dart';

// ─── Unified design tokens ───────────────────────────────────────────────────
class _T {
  // Primary palette — deep teal family
  static const teal900 = Color(0xFF063D38);
  static const teal800 = Color(0xFF0A6C63);
  static const teal700 = Color(0xFF0D8077);
  static const teal100 = Color(0xFFE6F4F2);
  static const teal50  = Color(0xFFF0F9F8);

  // Accent — warm slate for highlights
  static const slate   = Color(0xFF1E293B);
  static const ink     = Color(0xFF0F172A);

  // Surface
  static const white   = Colors.white;
  static const surface = Color(0xFFF8FAFB);
  static const border  = Color(0xFFE2ECEB);

  // Text
  static const textBody = Color(0xFF374151);
  static const textMid  = Color(0xFF6B7280);
  static const textSoft = Color(0xFF9CA3AF);

  // Category accents — restrained, teal-adjacent only
  static const catA = Color(0xFF0A6C63); // teal
  static const catB = Color(0xFF0E7490); // cyan-teal
  static const catC = Color(0xFF1D4ED8); // deep blue (one step away)
  static const catD = Color(0xFF065F46); // forest green

  static const radius = 20.0;
  static const radiusSm = 14.0;
  static const radiusXs = 10.0;
}

// ─── Page ────────────────────────────────────────────────────────────────────
class TechnologyPage extends StatelessWidget {
  const TechnologyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: _T.surface,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            // ── Hero ──────────────────────────────────────────────────────────
            const _HeroBanner(),
            const SizedBox(height: 20),

            // ── Intro ─────────────────────────────────────────────────────────
            Text(
              'Floating nuclear power units (FPUs) and marine-based small modular '
              'reactors (SMRs) represent a new generation of nuclear energy systems '
              'designed for flexibility, safety, and deployment in challenging coastal '
              'and remote environments.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: _T.textBody,
                    height: 1.6,
                  ),
            ),
            const SizedBox(height: 28),

            // ── Section: What Are FPUs ────────────────────────────────────────
            _SectionLabel(label: 'What Are FPUs and Marine SMRs'),
            const SizedBox(height: 14),
            const _TechCard(
              icon: Icons.directions_boat_rounded,
              title: 'Floating Nuclear Power Units',
              subtitle: 'Offshore Power Generation',
              description:
                  'Nuclear power plants built on floating platforms — ships or barges — '
                  'that generate electricity offshore and transmit it to land via '
                  'submarine cables.',
              highlights: [
                'Real-world: Akademik Lomonosov',
                'Proven in-operation technology',
                'Mobile deployment capability',
              ],
            ),
            const SizedBox(height: 12),
            const _TechCard(
              icon: Icons.build_circle_rounded,
              title: 'Marine-based Small Modular Reactors',
              subtitle: 'Compact Nuclear Solutions',
              description:
                  'Small, factory-built nuclear reactors designed for modular deployment '
                  'offshore or near coastal infrastructure, offering faster delivery than '
                  'traditional nuclear builds.',
              highlights: [
                'Factory-built for consistency',
                'Reduced construction complexity',
                'Cost-effective deployment',
              ],
            ),
            const SizedBox(height: 28),

            // ── Section: Key Technologies ─────────────────────────────────────
            _SectionLabel(label: 'Key Modern Technologies'),
            const SizedBox(height: 14),
            const _TechGrid(),
            const SizedBox(height: 28),

            // ── Section: Advantages ───────────────────────────────────────────
            _SectionLabel(label: 'Key Advantages for Namibia'),
            const SizedBox(height: 14),
            const _AdvantagesGrid(),
          ],
        ),
      ),
    );
  }
}

// ─── Hero Banner ─────────────────────────────────────────────────────────────
class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_T.teal900, _T.teal800],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(_T.radius),
        boxShadow: [
          BoxShadow(
            color: _T.teal800.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Eyebrow
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'ENERGY TECHNOLOGY',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Floating Nuclear Power\nand Marine SMRs',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Modern technologies powering coastal energy for Namibia',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.75),
                  height: 1.45,
                ),
          ),
          const SizedBox(height: 20),
          const Row(
            children: [
              Expanded(child: _StatPill(value: 'FPUs', label: 'Offshore power systems')),
              SizedBox(width: 10),
              Expanded(child: _StatPill(value: 'SMRs', label: 'Modular nuclear units')),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 11.5,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Section Label ────────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 4, height: 20, decoration: BoxDecoration(color: _T.teal800, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 10),
        Text(
          label,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: _T.ink,
                letterSpacing: -0.3,
              ),
        ),
      ],
    );
  }
}

// ─── Tech Card (unified, teal-only) ──────────────────────────────────────────
class _TechCard extends StatelessWidget {
  const _TechCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.highlights,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String description;
  final List<String> highlights;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _T.white,
        borderRadius: BorderRadius.circular(_T.radius),
        border: Border.all(color: _T.border),
        boxShadow: [
          BoxShadow(
            color: _T.teal800.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _T.teal100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: _T.teal800, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: _T.ink,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: _T.teal700,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            description,
            style: const TextStyle(color: _T.textBody, fontSize: 13.5, height: 1.5),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: highlights.map((h) => _Tag(label: h)).toList(),
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: _T.teal100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: _T.teal800,
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ─── Tech Grid (6 technology cards in a clean grid) ───────────────────────────
class _TechGrid extends StatelessWidget {
  const _TechGrid();

  static const _items = [
    _TechItem(Icons.precision_manufacturing_rounded, 'SMR Design', 'Factory-Built Efficiency',
        'Compact, factory-manufactured reactors that are scalable and faster to build. Incorporate passive safety systems for enhanced reliability.',
        ['Factory-manufactured', 'Scalable options', 'Faster timelines']),
    _TechItem(Icons.shield_rounded, 'Passive Safety', 'Enhanced Safety Features',
        'Safety systems that rely on natural cooling and physical principles rather than active mechanical systems, minimising operational risk.',
        ['Natural cooling', 'No active mechanics', 'Minimised core risk']),
    _TechItem(Icons.waves_rounded, 'Offshore Engineering', 'Marine-Resistant Design',
        'Reactor platforms engineered to withstand waves, corrosion, and harsh marine conditions. Mobility allows relocation when needed.',
        ['Wave resistant', 'Marine-grade build', 'Relocatable']),
    _TechItem(Icons.water_drop_rounded, 'Integrated Desalination', 'Dual-Purpose Systems',
        'Excess reactor heat powers desalination, producing both electricity and freshwater — directly addressing Namibia\'s water scarcity.',
        ['Waste heat use', 'Freshwater output', 'Dual-purpose']),
    _TechItem(Icons.monitor_heart_rounded, 'Remote Monitoring', 'Smart Digital Operations',
        'Advanced digital systems enable real-time monitoring, predictive maintenance, and reduced reliance on large on-site workforces.',
        ['Real-time data', 'Predictive maintenance', 'Reduced staffing']),
    _TechItem(Icons.factory_rounded, 'Modular Construction', 'Quality & Consistency',
        'Factory-built modules improve quality control, reduce delays, and deliver consistent safety standards across all deployments.',
        ['Controlled factory', 'Quality control', 'Consistent safety']),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < _items.length; i += 2) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _TechGridCard(item: _items[i])),
              const SizedBox(width: 12),
              Expanded(child: i + 1 < _items.length ? _TechGridCard(item: _items[i + 1]) : const SizedBox()),
            ],
          ),
          if (i + 2 < _items.length) const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _TechItem {
  const _TechItem(this.icon, this.title, this.subtitle, this.description, this.tags);
  final IconData icon;
  final String title;
  final String subtitle;
  final String description;
  final List<String> tags;
}

class _TechGridCard extends StatelessWidget {
  const _TechGridCard({required this.item});
  final _TechItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _T.white,
        borderRadius: BorderRadius.circular(_T.radius),
        border: Border.all(color: _T.border),
        boxShadow: [
          BoxShadow(
            color: _T.teal800.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _T.teal100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, color: _T.teal800, size: 22),
          ),
          const SizedBox(height: 12),
          Text(
            item.title,
            style: const TextStyle(
              color: _T.ink,
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            item.subtitle,
            style: const TextStyle(
              color: _T.teal700,
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            item.description,
            style: const TextStyle(color: _T.textMid, fontSize: 12, height: 1.45),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: item.tags
                .map((t) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _T.teal100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        t,
                        style: const TextStyle(
                          color: _T.teal800,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

// ─── Advantages Grid ──────────────────────────────────────────────────────────
class _AdvantagesGrid extends StatelessWidget {
  const _AdvantagesGrid();

  static const _items = [
    _AdvItem(Icons.power_rounded, 'Energy Stability', 'Reliable Coastal Power',
        'Provides stable, continuous power to coastal and remote regions, reducing dependence on costly diesel generators and unreliable imports.',
        ['24/7 reliable supply', 'Reduced import costs', 'Coastal industry support']),
    _AdvItem(Icons.waves_rounded, 'Coastal Deployment', 'Perfect Geographic Fit',
        'Namibia\'s Atlantic coastline offers ideal conditions — low seismic activity and proximity to demand centres like Walvis Bay.',
        ['Low seismic risk', 'Strategic locations', 'Near energy consumers']),
    _AdvItem(Icons.water_drop_rounded, 'Water Security', 'Desalination Solutions',
        'Addresses Namibia\'s critical water scarcity by producing freshwater through desalination powered by excess reactor heat.',
        ['Clean drinking water', 'Agricultural supply', 'Reduced scarcity']),
    _AdvItem(Icons.build_rounded, 'Infrastructure', 'Minimal Land Requirements',
        'Requires far less land than traditional nuclear plants, avoiding complex inland construction and lengthy permitting.',
        ['Minimal land use', 'Faster deployment', 'Reduced complexity']),
    _AdvItem(Icons.expand_rounded, 'Scalability', 'Adaptable Energy Solutions',
        'Start with single units and expand over time. Relocate capacity as energy needs shift across coastal regions.',
        ['Phased deployment', 'Relocatable capacity', 'Demand-responsive']),
    _AdvItem(Icons.flag_rounded, 'National Development', 'Strategic Alignment',
        'Directly supports Namibia Vision 2030 through industrial growth, sustainable energy transition, and meaningful carbon reductions.',
        ['Industrial growth', 'Carbon reduction', 'Sustainable goals']),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _items.map((item) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: _AdvantageCard(item: item),
      )).toList(),
    );
  }
}

class _AdvItem {
  const _AdvItem(this.icon, this.title, this.subtitle, this.description, this.benefits);
  final IconData icon;
  final String title;
  final String subtitle;
  final String description;
  final List<String> benefits;
}

class _AdvantageCard extends StatelessWidget {
  const _AdvantageCard({required this.item});
  final _AdvItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _T.white,
        borderRadius: BorderRadius.circular(_T.radius),
        border: Border.all(color: _T.border),
        boxShadow: [
          BoxShadow(
            color: _T.teal800.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [_T.teal900, _T.teal800],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    color: _T.ink,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.subtitle,
                  style: const TextStyle(color: _T.teal700, fontSize: 12.5, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 10),
                Text(
                  item.description,
                  style: const TextStyle(color: _T.textBody, fontSize: 13, height: 1.45),
                ),
                const SizedBox(height: 12),
                Column(
                  children: item.benefits.map((b) => Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 5,
                          height: 5,
                          decoration: const BoxDecoration(
                            color: _T.teal800,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(b, style: const TextStyle(color: _T.textBody, fontSize: 12.5, height: 1.3)),
                        ),
                      ],
                    ),
                  )).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleReportOutage(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Report Outage', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 20),
              TextField(decoration: InputDecoration(labelText: 'Your Location', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
              const SizedBox(height: 14),
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Describe the outage',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  hintText: 'When did it start and what did you observe?',
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFDC2626),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Outage reported! Our team is investigating.'), backgroundColor: Color(0xFFDC2626)));
                    Navigator.pop(context);
                  },
                  child: const Text('Submit Report', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleWaterSchedule(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Water Delivery Schedule', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 20),
            _ScheduleItem(day: 'Monday', time: '09:00 – 11:00', amount: '500 L'),
            const SizedBox(height: 10),
            _ScheduleItem(day: 'Wednesday', time: '14:00 – 16:00', amount: '500 L'),
            const SizedBox(height: 10),
            _ScheduleItem(day: 'Friday', time: '10:00 – 12:00', amount: '500 L'),
            const SizedBox(height: 10),
            _ScheduleItem(day: 'Sunday', time: '15:00 – 17:00', amount: '500 L'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: _T.teal100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_rounded, color: _T.teal800, size: 20),
                  SizedBox(width: 10),
                  Expanded(child: Text('Next delivery: Monday 09:00', style: TextStyle(color: _T.teal800, fontWeight: FontWeight.w600))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static const _actions = [
    {'title': 'Buy electricity', 'icon': Icons.electric_bolt_rounded, 'action': 'buy'},
    {'title': 'View billing', 'icon': Icons.receipt_long_rounded, 'action': 'billing'},
    {'title': 'Report outage', 'icon': Icons.report_problem_rounded, 'action': 'outage'},
    {'title': 'Water schedule', 'icon': Icons.water_drop_rounded, 'action': 'water'},
  ];

  @override
  Widget build(BuildContext context) {
    final w = (MediaQuery.of(context).size.width - 48) / 2;
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: _actions.map((a) => SizedBox(
        width: w,
        child: _QuickActionButton(
          title: a['title'] as String,
          icon: a['icon'] as IconData,
          action: a['action'] as String,
          onBuyElectricity: () => _handleBuyElectricity(context),
          onViewBilling: () => _handleViewBilling(context),
          onReportOutage: () => _handleReportOutage(context),
          onWaterSchedule: () => _handleWaterSchedule(context),
        ),
      )).toList(),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({
    required this.title,
    required this.icon,
    required this.action,
    required this.onBuyElectricity,
    required this.onViewBilling,
    required this.onReportOutage,
    required this.onWaterSchedule,
  });

  final String title;
  final IconData icon;
  final String action;
  final VoidCallback onBuyElectricity;
  final VoidCallback onViewBilling;
  final VoidCallback onReportOutage;
  final VoidCallback onWaterSchedule;

  VoidCallback get _cb => switch (action) {
        'buy' => onBuyElectricity,
        'billing' => onViewBilling,
        'outage' => onReportOutage,
        'water' => onWaterSchedule,
        _ => () {},
      };

  @override
  Widget build(BuildContext context) {
    final isOutage = action == 'outage';
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isOutage ? const Color(0xFFFEF2F2) : _T.teal100,
        foregroundColor: isOutage ? const Color(0xFFDC2626) : _T.teal800,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: isOutage ? const Color(0xFFDC2626).withValues(alpha: 0.15) : _T.teal800.withValues(alpha: 0.15),
          ),
        ),
        elevation: 0,
      ),
      onPressed: _cb,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 26),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
          ),
        ],
      ),
    );
  }
}

// ─── Supporting widgets ───────────────────────────────────────────────────────
class _PricingOption extends StatelessWidget {
  const _PricingOption({required this.plan, required this.rate, required this.features});
  final String plan;
  final String rate;
  final List<String> features;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _T.teal50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _T.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(plan, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              Text(rate, style: const TextStyle(fontWeight: FontWeight.w700, color: _T.teal800, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 8),
          ...features.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle_rounded, size: 16, color: _T.teal800),
                    const SizedBox(width: 8),
                    Text(f, style: const TextStyle(fontSize: 12.5, color: _T.textBody)),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _BillingRow extends StatelessWidget {
  const _BillingRow({required this.label, required this.value, this.isTotal = false});
  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontWeight: isTotal ? FontWeight.w800 : FontWeight.w500, fontSize: isTotal ? 15 : 13.5, color: _T.textBody)),
        Text(value, style: TextStyle(fontWeight: isTotal ? FontWeight.w800 : FontWeight.w600, fontSize: isTotal ? 15 : 13.5, color: isTotal ? _T.teal800 : _T.ink)),
      ],
    );
  }
}

class _ScheduleItem extends StatelessWidget {
  const _ScheduleItem({required this.day, required this.time, required this.amount});
  final String day;
  final String time;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: _T.teal50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _T.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(day, style: const TextStyle(fontWeight: FontWeight.w700, color: _T.ink)),
              Text(time, style: const TextStyle(fontSize: 12, color: _T.textMid)),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: _T.teal800, borderRadius: BorderRadius.circular(20)),
            child: Text(amount, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}



  void _handleBuyElectricity(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Buy Electricity', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 20),
            _PricingOption(plan: 'Standard Plan', rate: 'NAD 1.25/kWh', features: ['24/7 availability', 'Standard support', 'Monthly billing']),
            const SizedBox(height: 10),
            _PricingOption(plan: 'Industrial Plan', rate: 'NAD 0.95/kWh', features: ['Priority dispatch', 'Dedicated support', 'Volume discounts']),
            const SizedBox(height: 10),
            _PricingOption(plan: 'Premium Plan', rate: 'NAD 0.75/kWh', features: ['Guaranteed supply', '24/7 dedicated team', 'Custom contracts']),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _T.teal800,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Inquiry submitted! Sales team will contact you within 24 hours.')));
                  Navigator.pop(context);
                },
                child: const Text('Submit Inquiry', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleViewBilling(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Billing Details', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _T.teal100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('Due: April 15', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _T.teal800)),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Usage Summary
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _T.teal50,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _T.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Usage Summary (March 2026)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Electricity Usage', style: TextStyle(fontSize: 13)),
                      const Text('3,250 kWh', style: TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Water Production', style: TextStyle(fontSize: 13)),
                      const Text('750 m³', style: TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Peak Demand', style: TextStyle(fontSize: 13)),
                      const Text('85 kW', style: TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Detailed Charges
            const Text('Charges Breakdown', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
            const SizedBox(height: 12),

            _BillingRow(label: 'Base Energy Charge (0-100 kWh)', value: 'NAD 125.00'),
            const SizedBox(height: 8),
            _BillingRow(label: 'Standard Rate (101-500 kWh)', value: 'NAD 1,275.00'),
            const SizedBox(height: 8),
            _BillingRow(label: 'Peak Rate (501-3,250 kWh)', value: 'NAD 3,687.50'),
            const SizedBox(height: 8),
            _BillingRow(label: 'Demand Charge (85 kW × NAD 45)', value: 'NAD 3,825.00'),
            const SizedBox(height: 8),
            _BillingRow(label: 'Water Production (750 m³ × NAD 0.60)', value: 'NAD 450.00'),
            const SizedBox(height: 8),
            _BillingRow(label: 'Environmental Levy', value: 'NAD 125.00'),
            const SizedBox(height: 8),
            _BillingRow(label: 'Grid Infrastructure Fee', value: 'NAD 200.00'),

            const Divider(height: 24),

            // Savings Comparison
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E8),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF4CAF50).withValues(alpha: 0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.savings, size: 20, color: Color(0xFF4CAF50)),
                      const SizedBox(width: 8),
                      const Text('Cost Savings vs Diesel', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF4CAF50))),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text('You saved NAD 8,450 this month compared to diesel generators', style: TextStyle(fontSize: 12, color: Color(0xFF2E7D32))),
                ],
              ),
            ),

            const SizedBox(height: 16),

            _BillingRow(label: 'Total Amount Due', value: 'NAD 9,687.50', isTotal: true),

            const SizedBox(height: 20),

            // Payment Options
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: _T.teal800),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Download invoice...')));
                    },
                    icon: const Icon(Icons.download, size: 18),
                    label: const Text('Invoice'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _T.teal800,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Redirecting to secure payment portal...')));
                      Navigator.pop(context);
                    },
                    child: const Text('Pay Now', style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Auto-pay option
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _T.teal50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _T.border),
              ),
              child: Row(
                children: [
                  const Icon(Icons.repeat, size: 20, color: _T.teal800),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text('Enable auto-pay to avoid late fees', style: TextStyle(fontSize: 13)),
                  ),
                  Switch(
                    value: false,
                    onChanged: (value) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Auto-pay setup coming soon!')));
                    },
                    activeColor: _T.teal800,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleReportOutage(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Report Outage', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 20),
              TextField(decoration: InputDecoration(labelText: 'Your Location', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
              const SizedBox(height: 14),
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Describe the outage',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  hintText: 'When did it start and what did you observe?',
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFDC2626),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Outage reported! Our team is investigating.'), backgroundColor: Color(0xFFDC2626)));
                    Navigator.pop(context);
                  },
                  child: const Text('Submit Report', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleWaterSchedule(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Water Delivery Schedule', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 20),
            _ScheduleItem(day: 'Monday', time: '09:00 – 11:00', amount: '500 L'),
            const SizedBox(height: 10),
            _ScheduleItem(day: 'Wednesday', time: '14:00 – 16:00', amount: '500 L'),
            const SizedBox(height: 10),
            _ScheduleItem(day: 'Friday', time: '10:00 – 12:00', amount: '500 L'),
            const SizedBox(height: 10),
            _ScheduleItem(day: 'Sunday', time: '15:00 – 17:00', amount: '500 L'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: _T.teal100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_rounded, color: _T.teal800, size: 20),
                  SizedBox(width: 10),
                  Expanded(child: Text('Next delivery: Monday 09:00', style: TextStyle(color: _T.teal800, fontWeight: FontWeight.w600))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static const _actions = [
    {'title': 'Buy electricity', 'icon': Icons.electric_bolt_rounded, 'action': 'buy'},
    {'title': 'View billing', 'icon': Icons.receipt_long_rounded, 'action': 'billing'},
    {'title': 'Report outage', 'icon': Icons.report_problem_rounded, 'action': 'outage'},
    {'title': 'Water schedule', 'icon': Icons.water_drop_rounded, 'action': 'water'},
  ];

  @override
  Widget build(BuildContext context) {
    final w = (MediaQuery.of(context).size.width - 48) / 2;
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: _actions.map((a) => SizedBox(
        width: w,
        child: _QuickActionButton(
          title: a['title'] as String,
          icon: a['icon'] as IconData,
          action: a['action'] as String,
          onBuyElectricity: () => _handleBuyElectricity(context),
          onViewBilling: () => _handleViewBilling(context),
          onReportOutage: () => _handleReportOutage(context),
          onWaterSchedule: () => _handleWaterSchedule(context),
        ),
      )).toList(),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({
    required this.title,
    required this.icon,
    required this.action,
    required this.onBuyElectricity,
    required this.onViewBilling,
    required this.onReportOutage,
    required this.onWaterSchedule,
  });

  final String title;
  final IconData icon;
  final String action;
  final VoidCallback onBuyElectricity;
  final VoidCallback onViewBilling;
  final VoidCallback onReportOutage;
  final VoidCallback onWaterSchedule;

  VoidCallback get _cb => switch (action) {
        'buy' => onBuyElectricity,
        'billing' => onViewBilling,
        'outage' => onReportOutage,
        'water' => onWaterSchedule,
        _ => () {},
      };

  @override
  Widget build(BuildContext context) {
    final isOutage = action == 'outage';
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isOutage ? const Color(0xFFFEF2F2) : _T.teal100,
        foregroundColor: isOutage ? const Color(0xFFDC2626) : _T.teal800,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: isOutage ? const Color(0xFFDC2626).withValues(alpha: 0.15) : _T.teal800.withValues(alpha: 0.15),
          ),
        ),
        elevation: 0,
      ),
      onPressed: _cb,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 26),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
          ),
        ],
      ),
    );
  }
}

// ─── Supporting widgets ───────────────────────────────────────────────────────
class _PricingOption extends StatelessWidget {
  const _PricingOption({required this.plan, required this.rate, required this.features});
  final String plan;
  final String rate;
  final List<String> features;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _T.teal50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _T.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(plan, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              Text(rate, style: const TextStyle(fontWeight: FontWeight.w700, color: _T.teal800, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 8),
          ...features.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle_rounded, size: 16, color: _T.teal800),
                    const SizedBox(width: 8),
                    Text(f, style: const TextStyle(fontSize: 12.5, color: _T.textBody)),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _BillingRow extends StatelessWidget {
  const _BillingRow({required this.label, required this.value, this.isTotal = false});
  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontWeight: isTotal ? FontWeight.w800 : FontWeight.w500, fontSize: isTotal ? 15 : 13.5, color: _T.textBody)),
        Text(value, style: TextStyle(fontWeight: isTotal ? FontWeight.w800 : FontWeight.w600, fontSize: isTotal ? 15 : 13.5, color: isTotal ? _T.teal800 : _T.ink)),
      ],
    );
  }
}

class _ScheduleItem extends StatelessWidget {
  const _ScheduleItem({required this.day, required this.time, required this.amount});
  final String day;
  final String time;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: _T.teal50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _T.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(day, style: const TextStyle(fontWeight: FontWeight.w700, color: _T.ink)),
              Text(time, style: const TextStyle(fontSize: 12, color: _T.textMid)),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: _T.teal800, borderRadius: BorderRadius.circular(20)),
            child: Text(amount, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}