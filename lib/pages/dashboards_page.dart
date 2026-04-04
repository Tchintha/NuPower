import 'package:flutter/material.dart';

import '../ui/portal_design.dart';

class DashboardsPage extends StatefulWidget {
  const DashboardsPage({super.key});

  @override
  State<DashboardsPage> createState() => _DashboardsPageState();
}

class _DashboardsPageState extends State<DashboardsPage> {
  String selectedRegion = 'all';
  String selectedTechnology = 'all';

  final deploymentStatusData = const [
    _DeploymentStatus(
      location: 'Walvis Bay Lagoon',
      technology: 'Floating Solar',
      capacity: 450,
      status: 'Allowed',
      efficiency: 85,
    ),
    _DeploymentStatus(
      location: 'Kunene River Mouth',
      technology: 'Floating Wind',
      capacity: 320,
      status: 'Conditional',
      efficiency: 72,
    ),
    _DeploymentStatus(
      location: 'Zambezi Inlet',
      technology: 'Floating Solar',
      capacity: 280,
      status: 'Allowed',
      efficiency: 88,
    ),
    _DeploymentStatus(
      location: 'Swakop Estuary',
      technology: 'Floating Gas',
      capacity: 180,
      status: 'Prohibited',
      efficiency: 0,
    ),
    _DeploymentStatus(
      location: 'Hardap Dam',
      technology: 'Floating Solar',
      capacity: 520,
      status: 'Allowed',
      efficiency: 92,
    ),
    _DeploymentStatus(
      location: 'Okahandja Dam',
      technology: 'Floating Solar',
      capacity: 280,
      status: 'Conditional',
      efficiency: 78,
    ),
  ];

  final technologyComparisonData = const [
    _TechnologyComparison(
      name: 'Floating Solar',
      deploymentCount: 3,
      totalCapacity: 1050,
      avgEfficiency: 88,
      co2Savings: 1260,
    ),
    _TechnologyComparison(
      name: 'Floating Wind',
      deploymentCount: 1,
      totalCapacity: 320,
      avgEfficiency: 72,
      co2Savings: 256,
    ),
    _TechnologyComparison(
      name: 'Floating Gas',
      deploymentCount: 0,
      totalCapacity: 0,
      avgEfficiency: 0,
      co2Savings: 0,
    ),
    _TechnologyComparison(
      name: 'Floating Nuclear',
      deploymentCount: 0,
      totalCapacity: 0,
      avgEfficiency: 0,
      co2Savings: 0,
    ),
  ];

  final regulatoryComplianceData = const [
    _RegulatoryZone(
      name: 'Allowed Zones',
      count: 4,
      status: 'Approved',
      color: Color(0xFF2A8F6D),
    ),
    _RegulatoryZone(
      name: 'Conditional Zones',
      count: 2,
      status: 'Requires Review',
      color: Color(0xFFB7891D),
    ),
    _RegulatoryZone(
      name: 'Prohibited Zones',
      count: 3,
      status: 'Not Suitable',
      color: Color(0xFFB24836),
    ),
  ];

  final economicImpactData = const [
    _EconomicImpact(year: '2024', jobs: 125, revenue: 45.2),
    _EconomicImpact(year: '2025', jobs: 340, revenue: 128.5),
    _EconomicImpact(year: '2026', jobs: 650, revenue: 275.0),
    _EconomicImpact(year: '2027', jobs: 1200, revenue: 520.0),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredDeployments = _filteredDeployments;
    final totalCapacity =
        filteredDeployments.fold<int>(0, (sum, item) => sum + item.capacity);
    final avgEfficiency = filteredDeployments.isNotEmpty
        ? (filteredDeployments.fold<int>(0, (sum, item) => sum + item.efficiency) /
            filteredDeployments.length)
        : 0;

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
                    'FPU Market Dashboards',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Real-time analytics on Floating Power Unit deployment, efficiency, and regulatory status across Namibia.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.92),
                          height: 1.45,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            _FiltersRow(
              selectedRegion: selectedRegion,
              selectedTechnology: selectedTechnology,
              onRegionChanged: (value) =>
                  setState(() => selectedRegion = value),
              onTechnologyChanged: (value) =>
                  setState(() => selectedTechnology = value),
            ),
            const SizedBox(height: 18),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: [
                _MetricCard(
                  title: 'Active Deployments',
                  value: '${filteredDeployments.length}',
                  icon: Icons.location_on_rounded,
                  subtitle: 'Operational FPUs',
                ),
                _MetricCard(
                  title: 'Total Capacity',
                  value: '${totalCapacity}MW',
                  icon: Icons.bolt_rounded,
                  subtitle: 'Current fleet',
                ),
                _MetricCard(
                  title: 'Avg. Efficiency',
                  value: '${avgEfficiency.toStringAsFixed(0)}%',
                  icon: Icons.trending_up_rounded,
                  subtitle: 'Performance',
                ),
                _MetricCard(
                  title: 'Compliance Rate',
                  value: '67%',
                  icon: Icons.shield_outlined,
                  subtitle: 'Regulatory approved',
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              'Active Deployments & Viability',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            _DeploymentListCard(deployments: filteredDeployments),
            const SizedBox(height: 18),
            Text(
              'Technology Comparison',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            _TechnologyComparisonCard(technologies: technologyComparisonData),
            const SizedBox(height: 18),
            Text(
              'Regulatory Zones Status',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            _RegulatoryStatusCard(zones: regulatoryComplianceData),
            const SizedBox(height: 18),
            Text(
              'Economic Projections (5-Year)',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            _EconomicProjectionCard(impacts: economicImpactData),
            const SizedBox(height: 18),
            Text(
              'Environmental Benefits',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0x1A0A6C63)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _EnvironmentMetric(
                      icon: Icons.water_drop_outlined,
                      label: 'Water Preserved',
                      value: '12.4M m³/yr',
                      subtext: 'vs. traditional',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _EnvironmentMetric(
                      icon: Icons.cloud_off_outlined,
                      label: 'CO₂ Avoided',
                      value: '1,516 tonnes',
                      subtext: 'annual reduction',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<_DeploymentStatus> get _filteredDeployments {
    return deploymentStatusData.where((item) {
      if (selectedRegion != 'all' &&
          !item.location.toLowerCase().contains(selectedRegion)) {
        return false;
      }
      if (selectedTechnology != 'all' &&
          item.technology != selectedTechnology) {
        return false;
      }
      return true;
    }).toList();
  }
}

class _FiltersRow extends StatelessWidget {
  const _FiltersRow({
    required this.selectedRegion,
    required this.selectedTechnology,
    required this.onRegionChanged,
    required this.onTechnologyChanged,
  });

  final String selectedRegion;
  final String selectedTechnology;
  final ValueChanged<String> onRegionChanged;
  final ValueChanged<String> onTechnologyChanged;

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
        children: [
          Row(
            children: [
              Expanded(
                child: _DropdownBox(
                  value: selectedRegion,
                  label: 'Region',
                  items: const {
                    'all': 'All Regions',
                    'walvis': 'Walvis Bay',
                    'kunene': 'Kunene',
                    'zambezi': 'Zambezi',
                    'hardap': 'Hardap',
                  },
                  onChanged: onRegionChanged,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _DropdownBox(
                  value: selectedTechnology,
                  label: 'Technology',
                  items: const {
                    'all': 'All Types',
                    'Floating Solar': 'Floating Solar',
                    'Floating Wind': 'Floating Wind',
                    'Floating Gas': 'Floating Gas',
                    'Floating Nuclear': 'Floating Nuclear',
                  },
                  onChanged: onTechnologyChanged,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DropdownBox extends StatelessWidget {
  const _DropdownBox({
    required this.value,
    required this.label,
    required this.items,
    required this.onChanged,
  });

  final String value;
  final String label;
  final Map<String, String> items;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAF8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          onChanged: (selected) {
            if (selected != null) {
              onChanged(selected);
            }
          },
          items: items.entries
              .map(
                (entry) => DropdownMenuItem<String>(
                  value: entry.key,
                  child: Text(entry.value),
                ),
              )
              .toList(growable: false),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.subtitle,
  });

  final String title;
  final String value;
  final IconData icon;
  final String subtitle;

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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: PortalColors.brandPrimary, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: PortalColors.brandPrimary,
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              color: PortalColors.textSoft,
              fontSize: 12.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _DeploymentListCard extends StatelessWidget {
  const _DeploymentListCard({required this.deployments});

  final List<_DeploymentStatus> deployments;

  Color _statusColor(String status) {
    return switch (status) {
      'Allowed' => const Color(0xFF2A8F6D),
      'Conditional' => const Color(0xFFB7891D),
      'Prohibited' => const Color(0xFFB24836),
      _ => PortalColors.textSoft,
    };
  }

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
          if (deployments.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text('No deployments match your filters.'),
              ),
            )
          else
            for (var i = 0; i < deployments.length; i++) ...[
              Padding(
                padding: EdgeInsets.only(bottom: i < deployments.length - 1 ? 12 : 0),
                child: _DeploymentRow(
                  deployment: deployments[i],
                  statusColor: _statusColor(deployments[i].status),
                ),
              ),
            ],
        ],
      ),
    );
  }
}

class _DeploymentRow extends StatelessWidget {
  const _DeploymentRow({
    required this.deployment,
    required this.statusColor,
  });

  final _DeploymentStatus deployment;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAF8),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      deployment.location,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      deployment.technology,
                      style: const TextStyle(
                        fontSize: 12,
                        color: PortalColors.textSoft,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  deployment.status,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _MetricBadge(label: 'Capacity', value: '${deployment.capacity}MW'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MetricBadge(label: 'Efficiency', value: '${deployment.efficiency}%'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricBadge extends StatelessWidget {
  const _MetricBadge({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: PortalColors.textSoft),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ],
    );
  }
}

class _TechnologyComparisonCard extends StatelessWidget {
  const _TechnologyComparisonCard({required this.technologies});

  final List<_TechnologyComparison> technologies;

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
          for (var i = 0; i < technologies.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            _TechnologyRow(tech: technologies[i]),
          ],
        ],
      ),
    );
  }
}

class _TechnologyRow extends StatelessWidget {
  const _TechnologyRow({required this.tech});

  final _TechnologyComparison tech;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAF8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tech.name,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _MetricBadge(
                  label: 'Deployments',
                  value: '${tech.deploymentCount}',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MetricBadge(
                  label: 'Capacity',
                  value: '${tech.totalCapacity}MW',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MetricBadge(
                  label: 'Avg Eff.',
                  value: '${tech.avgEfficiency}%',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RegulatoryStatusCard extends StatelessWidget {
  const _RegulatoryStatusCard({required this.zones});

  final List<_RegulatoryZone> zones;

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
        children: [
          for (var i = 0; i < zones.length; i++) ...[
            if (i > 0) const SizedBox(width: 12),
            Expanded(
              child: _ZoneStatusItem(zone: zones[i]),
            ),
          ],
        ],
      ),
    );
  }
}

class _ZoneStatusItem extends StatelessWidget {
  const _ZoneStatusItem({required this.zone});

  final _RegulatoryZone zone;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: zone.color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: zone.color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: zone.color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${zone.count}',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: zone.color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            zone.name,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            zone.status,
            style: const TextStyle(
              fontSize: 11,
              color: PortalColors.textSoft,
            ),
          ),
        ],
      ),
    );
  }
}

class _EconomicProjectionCard extends StatelessWidget {
  const _EconomicProjectionCard({required this.impacts});

  final List<_EconomicImpact> impacts;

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
          for (var i = 0; i < impacts.length; i++) ...[
            if (i > 0) const Divider(height: 12),
            _ProjectionRow(impact: impacts[i]),
          ],
        ],
      ),
    );
  }
}

class _ProjectionRow extends StatelessWidget {
  const _ProjectionRow({required this.impact});

  final _EconomicImpact impact;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                impact.year,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              _MetricBadge(label: 'Jobs Created', value: '${impact.jobs}'),
              const SizedBox(height: 8),
              _MetricBadge(label: 'Revenue (M ZAR)', value: '${impact.revenue.toStringAsFixed(1)}'),
            ],
          ),
        ),
      ],
    );
  }
}

class _EnvironmentMetric extends StatelessWidget {
  const _EnvironmentMetric({
    required this.icon,
    required this.label,
    required this.value,
    required this.subtext,
  });

  final IconData icon;
  final String label;
  final String value;
  final String subtext;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: PortalColors.brandPrimary, size: 20),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: PortalColors.brandPrimary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subtext,
          style: const TextStyle(fontSize: 11, color: PortalColors.textSoft),
        ),
      ],
    );
  }
}

class _DeploymentStatus {
  const _DeploymentStatus({
    required this.location,
    required this.technology,
    required this.capacity,
    required this.status,
    required this.efficiency,
  });

  final String location;
  final String technology;
  final int capacity;
  final String status;
  final int efficiency;
}

class _TechnologyComparison {
  const _TechnologyComparison({
    required this.name,
    required this.deploymentCount,
    required this.totalCapacity,
    required this.avgEfficiency,
    required this.co2Savings,
  });

  final String name;
  final int deploymentCount;
  final int totalCapacity;
  final int avgEfficiency;
  final int co2Savings;
}

class _RegulatoryZone {
  const _RegulatoryZone({
    required this.name,
    required this.count,
    required this.status,
    required this.color,
  });

  final String name;
  final int count;
  final String status;
  final Color color;
}

class _EconomicImpact {
  const _EconomicImpact({
    required this.year,
    required this.jobs,
    required this.revenue,
  });

  final String year;
  final int jobs;
  final double revenue;
}
