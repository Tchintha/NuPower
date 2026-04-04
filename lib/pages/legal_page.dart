import 'package:flutter/material.dart';

import '../ui/portal_components.dart';
import '../ui/portal_design.dart';

enum _ZoneStatus { allowed, conditional, prohibited }

class _LawBlock {
  const _LawBlock({
    required this.title,
    required this.authority,
    required this.keyRules,
    required this.fpuImpact,
  });

  final String title;
  final String authority;
  final List<String> keyRules;
  final List<String> fpuImpact;
}

class _ZoneRule {
  const _ZoneRule({
    required this.name,
    required this.status,
    required this.coordinatesHint,
    required this.reasons,
    required this.disadvantages,
    required this.requiredChecks,
  });

  final String name;
  final _ZoneStatus status;
  final Offset coordinatesHint;
  final List<String> reasons;
  final List<String> disadvantages;
  final List<String> requiredChecks;
}

class LegalPage extends StatefulWidget {
  const LegalPage({super.key});

  @override
  State<LegalPage> createState() => _LegalPageState();
}

class _LegalPageState extends State<LegalPage> {
  static const List<String> _technologyTypes = [
    'Floating Solar',
    'Floating Wind',
    'Floating Gas',
    'Floating Nuclear',
  ];

  static const List<_LawBlock> _laws = [
    _LawBlock(
      title: 'Environmental Management Act 7 of 2007',
      authority: 'Ministry of Environment, Forestry and Tourism',
      keyRules: [
        'Environmental Impact Assessment (EIA) is required before project approval.',
        'Environmental Clearance Certificate is needed for implementation.',
        'Ecosystem, pollution, and biodiversity effects must be documented and mitigated.',
      ],
      fpuImpact: [
        'Floating solar proposals must assess water quality, aquatic health, and shading impacts.',
        'Offshore systems must assess marine biodiversity and cumulative coastal impacts.',
      ],
    ),
    _LawBlock(
      title: 'Marine Resources Act 27 of 2000',
      authority: 'Marine and fisheries governance bodies',
      keyRules: [
        'Marine biodiversity and fisheries must be protected.',
        'Infrastructure that materially disrupts breeding zones or fishing grounds may be rejected.',
      ],
      fpuImpact: [
        'Floating wind and wave projects must avoid sensitive habitats and commercial fisheries routes.',
      ],
    ),
    _LawBlock(
      title: 'Water Resources Management Act 11 of 2013',
      authority: 'Water regulation authorities',
      keyRules: [
        'Use of dams, rivers, and water bodies requires authorization and quality safeguards.',
        'Operators must prevent contamination and protect downstream users.',
      ],
      fpuImpact: [
        'Dam-based floating solar requires water-use permissions and quality protection measures.',
      ],
    ),
    _LawBlock(
      title: 'Electricity Sector Licensing',
      authority: 'Electricity Control Board of Namibia (ECB)',
      keyRules: [
        'Generation projects require licensing and grid-connection approval.',
        'Technical and operational compliance is required before full operation.',
      ],
      fpuImpact: [
        'All FPU technologies require licensing and connection clearance, not only environmental approvals.',
      ],
    ),
    _LawBlock(
      title: 'Ports and Maritime Safety Framework',
      authority: 'Namibian Ports Authority + IMO-aligned maritime rules',
      keyRules: [
        'Projects must not obstruct shipping lanes or safety zones.',
        'Pollution prevention and navigation safety protocols must be met.',
      ],
      fpuImpact: [
        'Powership and offshore deployments need strict siting, fuel handling, and emergency planning compliance.',
      ],
    ),
  ];

  static const List<_ZoneRule> _zones = [
    _ZoneRule(
      name: 'Namib-Skeleton Coast National Park',
      status: _ZoneStatus.prohibited,
      coordinatesHint: Offset(0.18, 0.2),
      reasons: [
        'Strict conservation priorities and protected habitat status.',
      ],
      disadvantages: [
        'High biodiversity disturbance risk.',
        'Conflict with conservation obligations and permitting barriers.',
      ],
      requiredChecks: ['Conservation exclusion screening'],
    ),
    _ZoneRule(
      name: 'Namibian Islands Marine Protected Area',
      status: _ZoneStatus.prohibited,
      coordinatesHint: Offset(0.28, 0.72),
      reasons: [
        'Sensitive seabird, penguin, and seal habitats.',
      ],
      disadvantages: [
        'High ecological sensitivity and litigation/regulatory risk.',
        'Likely permit rejection for industrial structures.',
      ],
      requiredChecks: ['Marine protected area exclusion'],
    ),
    _ZoneRule(
      name: 'Walvis Bay Lagoon (Ramsar)',
      status: _ZoneStatus.prohibited,
      coordinatesHint: Offset(0.25, 0.42),
      reasons: [
        'Internationally significant wetland and migratory bird zone.',
      ],
      disadvantages: [
        'Major habitat disruption risk for bird populations.',
        'High reputational and environmental compliance risk.',
      ],
      requiredChecks: ['Ramsar compliance exclusion'],
    ),
    _ZoneRule(
      name: 'Walvis Bay Port Lanes',
      status: _ZoneStatus.conditional,
      coordinatesHint: Offset(0.32, 0.46),
      reasons: [
        'Shipping safety and navigation continuity must be protected.',
      ],
      disadvantages: [
        'Traffic conflict with vessels and logistics operations.',
        'Additional maritime safety cost and clearance complexity.',
      ],
      requiredChecks: [
        'Port authority clearance',
        'Navigation corridor assessment',
      ],
    ),
    _ZoneRule(
      name: 'Luderitz Port Approaches',
      status: _ZoneStatus.conditional,
      coordinatesHint: Offset(0.37, 0.8),
      reasons: [
        'Navigation and docking lanes require separation from fixed floating assets.',
      ],
      disadvantages: [
        'Potential operational interference with marine traffic.',
        'Higher insurance and safety monitoring requirements.',
      ],
      requiredChecks: [
        'Port + maritime safety approval',
        'Emergency exclusion zone plan',
      ],
    ),
    _ZoneRule(
      name: 'Hardap Dam',
      status: _ZoneStatus.conditional,
      coordinatesHint: Offset(0.78, 0.56),
      reasons: [
        'Strong floating solar potential with water quality safeguards required.',
      ],
      disadvantages: [
        'Potential aquatic ecosystem disturbance if unmanaged.',
        'Water quality non-compliance could halt operations.',
      ],
      requiredChecks: [
        'EIA approval',
        'Water-use authorization',
        'Aquatic monitoring plan',
      ],
    ),
    _ZoneRule(
      name: 'Naute Dam',
      status: _ZoneStatus.conditional,
      coordinatesHint: Offset(0.83, 0.72),
      reasons: [
        'Potential FPV deployment subject to strict environmental controls.',
      ],
      disadvantages: [
        'Risk to reservoir ecology and abstraction quality without controls.',
      ],
      requiredChecks: [
        'EIA approval',
        'Water quality safeguards',
      ],
    ),
    _ZoneRule(
      name: 'North Coastal Pilot Corridor',
      status: _ZoneStatus.allowed,
      coordinatesHint: Offset(0.41, 0.28),
      reasons: [
        'Lower overlap with sensitive protected zones and major shipping channels.',
        'Can be designated as a controlled pilot area for phased offshore deployment.',
      ],
      disadvantages: [
        'Still requires baseline marine surveys and monitoring programs.',
        'Grid extension cost can be significant if transmission is weak.',
      ],
      requiredChecks: [
        'EIA approval',
        'Grid connection study',
        'Marine safety clearance',
      ],
    ),
  ];

  _ZoneStatus? _statusFilter;
  _ZoneRule _selectedZone = _zones[0];
  String _selectedTechnology = _technologyTypes[0];

  Color _statusColor(_ZoneStatus status) {
    switch (status) {
      case _ZoneStatus.allowed:
        return const Color(0xFF1B8C5A);
      case _ZoneStatus.conditional:
        return const Color(0xFFB7891D);
      case _ZoneStatus.prohibited:
        return const Color(0xFFB24836);
    }
  }

  String _statusText(_ZoneStatus status) {
    switch (status) {
      case _ZoneStatus.allowed:
        return 'Allowed';
      case _ZoneStatus.conditional:
        return 'Conditional';
      case _ZoneStatus.prohibited:
        return 'Prohibited';
    }
  }

  List<_ZoneRule> get _filteredZones {
    if (_statusFilter == null) return _zones;
    return _zones.where((zone) => zone.status == _statusFilter).toList(growable: false);
  }

  _ZoneRule get _activeZone {
    final filtered = _filteredZones;
    if (filtered.isEmpty) {
      return _selectedZone;
    }
    if (filtered.contains(_selectedZone)) {
      return _selectedZone;
    }
    return filtered.first;
  }

  bool _isDamSite(_ZoneRule zone) => zone.name.contains('Dam');

  bool _isCoastalSite(_ZoneRule zone) {
    final lower = zone.name.toLowerCase();
    return lower.contains('coastal') ||
        lower.contains('bay') ||
        lower.contains('lagoon') ||
        lower.contains('port') ||
        lower.contains('marine');
  }

  String _recommendedTechnology(_ZoneRule zone) {
    if (zone.status == _ZoneStatus.prohibited) {
      return 'No deployment recommended';
    }
    if (_isDamSite(zone)) {
      return 'Floating Solar';
    }
    if (_isCoastalSite(zone)) {
      return zone.status == _ZoneStatus.allowed
          ? 'Floating Wind'
          : 'Floating Solar';
    }
    return 'Floating Solar';
  }

  int _calculateSiteScore(_ZoneRule zone, String tech) {
    var score = switch (zone.status) {
      _ZoneStatus.allowed => 84,
      _ZoneStatus.conditional => 56,
      _ZoneStatus.prohibited => 10,
    };

    score -= zone.requiredChecks.length * 3;

    switch (tech) {
      case 'Floating Solar':
        score += _isDamSite(zone) ? 16 : -4;
        break;
      case 'Floating Wind':
        score += _isCoastalSite(zone) ? 12 : -8;
        break;
      case 'Floating Gas':
        score += _isCoastalSite(zone) ? 4 : -10;
        break;
      case 'Floating Nuclear':
        score += _isCoastalSite(zone) ? 2 : -14;
        score -= 10;
        break;
    }

    if (zone.status == _ZoneStatus.prohibited) {
      score = score.clamp(0, 25);
    }

    return score.clamp(0, 100);
  }

  List<String> _scoreReasons(_ZoneRule zone, String tech, int score) {
    final reasons = <String>[
      'Base legal status for this site is ${_statusText(zone.status).toLowerCase()}.',
      'Compliance load includes ${zone.requiredChecks.length} key approvals/checks.',
    ];

    if (tech == 'Floating Solar' && _isDamSite(zone)) {
      reasons.add('Technology-site fit is strong because this is an inland dam context.');
    } else if (tech == 'Floating Wind' && _isCoastalSite(zone)) {
      reasons.add('Technology-site fit is positive because this site is coastal/marine.');
    } else if (tech == 'Floating Nuclear') {
      reasons.add('Additional legal complexity applies due to higher safety, emergency, and regulatory burden.');
    }

    if (score < 35) {
      reasons.add('Score is low: this location is likely unsuitable without major legal and policy changes.');
    } else if (score < 65) {
      reasons.add('Score is moderate: project may proceed only with careful mitigation, phased approvals, and strict monitoring.');
    } else {
      reasons.add('Score is favorable: still requires full compliance, but legal feasibility is comparatively stronger.');
    }

    return reasons;
  }

  @override
  Widget build(BuildContext context) {
    final filteredZones = _filteredZones;
    final activeZone = _activeZone;
    final siteScore = _calculateSiteScore(activeZone, _selectedTechnology);
    final scoreReasons = _scoreReasons(activeZone, _selectedTechnology, siteScore);
    final recommendedTechnology = _recommendedTechnology(activeZone);

    return SafeArea(
      child: Container(
        decoration:
            const BoxDecoration(gradient: PortalGradients.pageBackground),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            const PortalSectionHeroCard(
              title: 'Laws and Regulations',
              description:
                  'Namibia does not yet have one dedicated floating power law, so projects are governed through environmental, marine, water, maritime, and energy licensing frameworks.',
            ),
            const SizedBox(height: 18),
            const PortalStatusNotice(
              text:
                  'Regulatory logic engine: Green = allowed, Yellow = conditional, Red = prohibited. Use this page to pre-screen sites before technical design.',
            ),
            const SizedBox(height: 18),
            const _SectionTitle('Core Legal Frameworks'),
            const SizedBox(height: 10),
            for (final law in _laws) ...[
              _LawCard(law: law),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 8),
            const _SectionTitle('Map View Logic and Zone Screening'),
            const SizedBox(height: 10),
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
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ChoiceChip(
                        label: const Text('All'),
                        selected: _statusFilter == null,
                        onSelected: (_) => setState(() => _statusFilter = null),
                      ),
                      ChoiceChip(
                        label: const Text('Allowed'),
                        selected: _statusFilter == _ZoneStatus.allowed,
                        onSelected: (_) => setState(() => _statusFilter = _ZoneStatus.allowed),
                      ),
                      ChoiceChip(
                        label: const Text('Conditional'),
                        selected: _statusFilter == _ZoneStatus.conditional,
                        onSelected: (_) => setState(() => _statusFilter = _ZoneStatus.conditional),
                      ),
                      ChoiceChip(
                        label: const Text('Prohibited'),
                        selected: _statusFilter == _ZoneStatus.prohibited,
                        onSelected: (_) => setState(() => _statusFilter = _ZoneStatus.prohibited),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _ZoneMapCard(
                    zones: filteredZones,
                    statusColor: _statusColor,
                    onSelected: (zone) => setState(() => _selectedZone = zone),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<_ZoneRule>(
                    value: filteredZones.contains(_selectedZone)
                        ? _selectedZone
                        : (filteredZones.isNotEmpty ? filteredZones.first : null),
                    decoration: const InputDecoration(
                      labelText: 'Selected site',
                      border: OutlineInputBorder(),
                    ),
                    items: filteredZones
                        .map(
                          (zone) => DropdownMenuItem<_ZoneRule>(
                            value: zone,
                            child: Text('${zone.name} (${_statusText(zone.status)})'),
                          ),
                        )
                        .toList(growable: false),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedZone = value);
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 350),
                    child: _ZoneDecisionCard(
                      key: ValueKey(activeZone.name),
                      zone: activeZone,
                      statusColor: _statusColor(activeZone.status),
                      statusText: _statusText(activeZone.status),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _SiteScoreCard(
                    score: siteScore,
                    technologyTypes: _technologyTypes,
                    selectedTechnology: _selectedTechnology,
                    onTechnologyChanged: (value) {
                      setState(() => _selectedTechnology = value);
                    },
                    recommendedTechnology: recommendedTechnology,
                    onUseRecommended: () {
                      if (recommendedTechnology != 'No deployment recommended') {
                        setState(() => _selectedTechnology = recommendedTechnology);
                      }
                    },
                    zoneName: activeZone.name,
                    reasons: scoreReasons,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const _SectionTitle('Regulatory Impact and Disadvantage Analysis'),
            const SizedBox(height: 10),
            const _SectionCard(
              title: 'Why some locations are restricted',
              items: [
                'Protected areas are ecologically sensitive and carry legal obligations that can prohibit industrial placement.',
                'Port and shipping zones prioritize navigation safety, reducing available deployment corridors.',
                'Fishing grounds can trigger conflict with food security and commercial livelihoods.',
              ],
            ),
            const SizedBox(height: 10),
            const _SectionCard(
              title: 'Disadvantages of placing plants in constrained zones',
              items: [
                'Higher compliance cost due to extra studies, monitoring, and mitigation requirements.',
                'Longer approval timelines and increased project delay risk.',
                'Potential legal disputes and reputational damage if biodiversity or community concerns are not resolved.',
                'Operational restrictions that reduce technical flexibility and increase life-cycle cost.',
              ],
            ),
            const SizedBox(height: 16),
            const _SectionTitle('Compliance Readiness Charts'),
            const SizedBox(height: 10),
            const _ComplianceChartCard(),
            const SizedBox(height: 10),
            const _SectionCard(
              title: 'How to use this in the app',
              items: [
                'Smart site filter: Green/Yellow/Red zone classification for quick pre-screening.',
                'Checklist engine: EIA, marine clearance, licensing, and grid approval tracking.',
                'AI suggestion logic: Recommend technology type by legal fit + environmental risk.',
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w900,
            fontSize: 20,
          ),
    );
  }
}

class _LawCard extends StatelessWidget {
  const _LawCard({required this.law});

  final _LawBlock law;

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
            law.title,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15),
          ),
          const SizedBox(height: 4),
          Text(
            law.authority,
            style: const TextStyle(
              color: PortalColors.brandPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          const Text('Key rules', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          for (final rule in law.keyRules) _BulletLine(text: rule),
          const SizedBox(height: 8),
          const Text('FPU impact', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          for (final impact in law.fpuImpact)
            _BulletLine(text: impact, color: const Color(0xFF126E53)),
        ],
      ),
    );
  }
}

class _ZoneMapCard extends StatelessWidget {
  const _ZoneMapCard({
    required this.zones,
    required this.statusColor,
    required this.onSelected,
  });

  final List<_ZoneRule> zones;
  final Color Function(_ZoneStatus) statusColor;
  final ValueChanged<_ZoneRule> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [Color(0xFFEAF6F4), Color(0xFFF5FBFA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0x2A0A6C63)),
      ),
      child: Stack(
        children: [
          const Positioned(
            left: 12,
            top: 10,
            child: Text(
              'Namibia screening map logic',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: PortalColors.textSoft,
              ),
            ),
          ),
          for (final zone in zones)
            Positioned(
              left: 12 + (zone.coordinatesHint.dx * 180),
              top: 34 + (zone.coordinatesHint.dy * 140),
              child: GestureDetector(
                onTap: () => onSelected(zone),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  decoration: BoxDecoration(
                    color: statusColor(zone.status),
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x22000000),
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Text(
                    zone.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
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

class _ZoneDecisionCard extends StatelessWidget {
  const _ZoneDecisionCard({
    super.key,
    required this.zone,
    required this.statusColor,
    required this.statusText,
  });

  final _ZoneRule zone;
  final Color statusColor;
  final String statusText;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FCFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x220A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  zone.name,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  statusText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Reasons', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          for (final reason in zone.reasons) _BulletLine(text: reason),
          const SizedBox(height: 8),
          const Text('Impacts / disadvantages', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          for (final item in zone.disadvantages)
            _BulletLine(text: item, color: const Color(0xFF9E3E2E)),
          const SizedBox(height: 8),
          const Text('Required checks', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final check in zone.requiredChecks)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF4F2),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    check,
                    style: const TextStyle(
                      color: PortalColors.brandPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ComplianceChartCard extends StatelessWidget {
  const _ComplianceChartCard();

  @override
  Widget build(BuildContext context) {
    const chartData = [
      ('Floating Solar', 42.0, Color(0xFF2A8F6D)),
      ('Floating Wind', 63.0, Color(0xFF2A6FA8)),
      ('Floating Gas', 71.0, Color(0xFFB57D25)),
      ('Floating Nuclear', 86.0, Color(0xFF9C4A3C)),
    ];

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
          const Text(
            'Regulatory burden score by technology',
            style: TextStyle(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          const Text(
            'Higher score = more approvals, constraints, and monitoring obligations.',
            style: TextStyle(color: PortalColors.textSoft, height: 1.35),
          ),
          const SizedBox(height: 10),
          for (final row in chartData)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _AnimatedBar(
                label: row.$1,
                value: row.$2,
                color: row.$3,
              ),
            ),
        ],
      ),
    );
  }
}

class _SiteScoreCard extends StatelessWidget {
  const _SiteScoreCard({
    required this.score,
    required this.technologyTypes,
    required this.selectedTechnology,
    required this.onTechnologyChanged,
    required this.recommendedTechnology,
    required this.onUseRecommended,
    required this.zoneName,
    required this.reasons,
  });

  final int score;
  final List<String> technologyTypes;
  final String selectedTechnology;
  final ValueChanged<String> onTechnologyChanged;
  final String recommendedTechnology;
  final VoidCallback onUseRecommended;
  final String zoneName;
  final List<String> reasons;

  Color get _scoreColor {
    if (score >= 65) return const Color(0xFF1B8C5A);
    if (score >= 35) return const Color(0xFFB7891D);
    return const Color(0xFFB24836);
  }

  String get _scoreBand {
    if (score >= 65) return 'High Feasibility';
    if (score >= 35) return 'Moderate Feasibility';
    return 'Low Feasibility';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FCFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x220A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Site Score Calculator (0-100)',
            style: TextStyle(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: selectedTechnology,
            decoration: const InputDecoration(
              labelText: 'Technology type',
              border: OutlineInputBorder(),
            ),
            items: technologyTypes
                .map(
                  (item) => DropdownMenuItem<String>(
                    value: item,
                    child: Text(item),
                  ),
                )
                .toList(growable: false),
            onChanged: (value) {
              if (value != null) onTechnologyChanged(value);
            },
          ),
          const SizedBox(height: 10),
          Text(
            'Location: $zoneName',
            style: const TextStyle(
              color: PortalColors.textSoft,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '$score',
                style: TextStyle(
                  fontSize: 28,
                  color: _scoreColor,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _scoreColor,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  _scoreBand,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF7F5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.tips_and_updates_rounded,
                    size: 16, color: PortalColors.brandPrimary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Recommended technology: $recommendedTechnology',
                    style: const TextStyle(
                      color: PortalColors.brandPrimary,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: recommendedTechnology == 'No deployment recommended'
                      ? null
                      : onUseRecommended,
                  child: const Text('Use Recommended'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: score / 100),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => LinearProgressIndicator(
              minHeight: 10,
              borderRadius: BorderRadius.circular(999),
              value: value,
              color: _scoreColor,
              backgroundColor: const Color(0xFFE2ECEA),
            ),
          ),
          const SizedBox(height: 10),
          const Text('Why this score', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          for (final reason in reasons) _BulletLine(text: reason),
        ],
      ),
    );
  }
}

class _AnimatedBar extends StatelessWidget {
  const _AnimatedBar({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                Text(
                  '${value.toInt()} / 100',
                  style: const TextStyle(
                    color: PortalColors.textSoft,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: value),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (context, animatedValue, _) {
                return Stack(
                  children: [
                    Container(
                      width: width,
                      height: 10,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE7EFED),
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    Container(
                      width: width * (animatedValue / 100),
                      height: 10,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.items});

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
          Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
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

class _BulletLine extends StatelessWidget {
  const _BulletLine({required this.text, this.color = PortalColors.brandPrimary});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: PortalColors.textSoft,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
