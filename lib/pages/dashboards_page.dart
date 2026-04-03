import 'package:flutter/material.dart';

import '../ui/portal_design.dart';

class DashboardsPage extends StatefulWidget {
  const DashboardsPage({super.key});

  @override
  State<DashboardsPage> createState() => _DashboardsPageState();
}

class _DashboardsPageState extends State<DashboardsPage> {
  String selectedTimeRange = '1year';
  String selectedRegion = 'all';

  final productionData = const [
    _ProductionPoint(month: 'Jan', rossing: 210, husab: 458),
    _ProductionPoint(month: 'Feb', rossing: 195, husab: 442),
    _ProductionPoint(month: 'Mar', rossing: 220, husab: 475),
    _ProductionPoint(month: 'Apr', rossing: 205, husab: 460),
    _ProductionPoint(month: 'May', rossing: 225, husab: 480),
    _ProductionPoint(month: 'Jun', rossing: 210, husab: 465),
  ];

  final priceData = const [
    _PricePoint(date: 'Q1 2024', spotPrice: 103, contractPrice: 85),
    _PricePoint(date: 'Q2 2024', spotPrice: 108, contractPrice: 87),
    _PricePoint(date: 'Q3 2024', spotPrice: 82, contractPrice: 82),
    _PricePoint(date: 'Q4 2024', spotPrice: 78, contractPrice: 80),
  ];

  final exportData = const [
    _ExportSlice(label: 'China', value: 45, color: Color(0xFFFF6B6B)),
    _ExportSlice(label: 'USA', value: 25, color: Color(0xFF4ECDC4)),
    _ExportSlice(label: 'France', value: 15, color: Color(0xFF45B7D1)),
    _ExportSlice(label: 'UK', value: 10, color: Color(0xFF96CEB4)),
    _ExportSlice(label: 'Others', value: 5, color: Color(0xFFFECA57)),
  ];

  final employmentData = const [
    _EmploymentPoint(year: '2020', direct: 8500, indirect: 12000),
    _EmploymentPoint(year: '2021', direct: 9200, indirect: 13500),
    _EmploymentPoint(year: '2022', direct: 9800, indirect: 14200),
    _EmploymentPoint(year: '2023', direct: 10500, indirect: 15000),
    _EmploymentPoint(year: '2024', direct: 11200, indirect: 16000),
  ];

  @override
  Widget build(BuildContext context) {
    final productionTotal = _currentProductionTotal;
    final activeMines = selectedRegion == 'all' ? 2 : 1;
    final capacity = selectedRegion == 'erongo'
        ? 92
        : selectedRegion == 'khomas'
            ? 85
            : 87;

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
                    'Interactive Dashboards',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Real-time analytics and insights into Namibia\'s uranium mining industry, presented in a compact native layout.',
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
              selectedTimeRange: selectedTimeRange,
              selectedRegion: selectedRegion,
              onTimeRangeChanged: (value) =>
                  setState(() => selectedTimeRange = value),
              onRegionChanged: (value) =>
                  setState(() => selectedRegion = value),
              onRefresh: () => setState(() {}),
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
                  title: 'Total Production',
                  value: '$productionTotal tonnes',
                  icon: Icons.bar_chart_rounded,
                  subtitle: selectedRegion == 'all'
                      ? 'All regions'
                      : selectedRegion == 'erongo'
                          ? 'Rössing'
                          : 'Husab',
                ),
                _MetricCard(
                  title: 'Active Mines',
                  value: '$activeMines',
                  icon: Icons.trending_up_rounded,
                  subtitle: selectedRegion == 'all'
                      ? 'Rössing & Husab'
                      : selectedRegion == 'erongo'
                          ? 'Rössing'
                          : 'Husab',
                ),
                const _MetricCard(
                  title: 'World Ranking',
                  value: '#2',
                  icon: Icons.public_rounded,
                  subtitle: 'Global producer',
                ),
                _MetricCard(
                  title: 'Capacity',
                  value: '$capacity%',
                  icon: Icons.filter_alt_rounded,
                  subtitle: 'Capacity utilization',
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              'Production',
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
              child: _ProductionChart(data: productionData),
            ),
            const SizedBox(height: 18),
            Text(
              'Market and Exports',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            _SimpleLineCard(
              title: 'Uranium Price Trends',
              rows: priceData
                  .map((entry) =>
                      '${entry.date}: spot ${entry.spotPrice} / contract ${entry.contractPrice}')
                  .toList(growable: false),
            ),
            const SizedBox(height: 12),
            _SimpleLineCard(
              title: 'Export Destinations',
              rows: exportData
                  .map((entry) => '${entry.label}: ${entry.value}%')
                  .toList(growable: false),
            ),
            const SizedBox(height: 18),
            Text(
              'Employment and Environment',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            _SimpleLineCard(
              title: 'Employment Trends',
              rows: employmentData
                  .map((entry) =>
                      '${entry.year}: direct ${entry.direct}, indirect ${entry.indirect}')
                  .toList(growable: false),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0x1A0A6C63)),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: _EnvironmentCard(
                      title: 'Water Usage',
                      value: '2.3M m³',
                      note: 'Annual consumption',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _EnvironmentCard(
                      title: 'CO2 Emissions',
                      value: '45,000 tonnes',
                      note: '-8% from last year',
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

  int get _currentProductionTotal {
    if (selectedTimeRange == '1month') {
      final latest = productionData.last;
      return latest.rossing + latest.husab;
    }

    return productionData.fold<int>(
        0, (sum, point) => sum + point.rossing + point.husab);
  }
}

class _FiltersRow extends StatelessWidget {
  const _FiltersRow({
    required this.selectedTimeRange,
    required this.selectedRegion,
    required this.onTimeRangeChanged,
    required this.onRegionChanged,
    required this.onRefresh,
  });

  final String selectedTimeRange;
  final String selectedRegion;
  final ValueChanged<String> onTimeRangeChanged;
  final ValueChanged<String> onRegionChanged;
  final VoidCallback onRefresh;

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
                  value: selectedTimeRange,
                  items: const {
                    '1month': 'Last Month',
                    '3months': 'Last 3 Months',
                    '6months': 'Last 6 Months',
                    '1year': 'Last Year',
                    '5years': 'Last 5 Years',
                  },
                  onChanged: onTimeRangeChanged,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _DropdownBox(
                  value: selectedRegion,
                  items: const {
                    'all': 'All Regions',
                    'erongo': 'Erongo',
                    'khomas': 'Khomas',
                    'otjozondjupa': 'Otjozondjupa',
                  },
                  onChanged: onRegionChanged,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onRefresh,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Refresh'),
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
    required this.items,
    required this.onChanged,
  });

  final String value;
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

class _ProductionChart extends StatelessWidget {
  const _ProductionChart({required this.data});

  final List<_ProductionPoint> data;

  @override
  Widget build(BuildContext context) {
    final maxTotal = data
        .map((point) => point.rossing + point.husab)
        .fold<int>(0, (maxValue, total) => total > maxValue ? total : maxValue);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 200,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final point in data)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (point.husab > 0)
                          Container(
                            height: 120 * point.husab / maxTotal,
                            decoration: const BoxDecoration(
                              color: Color(0xFF4ECDC4),
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(10),
                              ),
                            ),
                          ),
                        if (point.rossing > 0)
                          Container(
                            height: 120 * point.rossing / maxTotal,
                            decoration: const BoxDecoration(
                              color: Color(0xFFFF6B6B),
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(10),
                              ),
                            ),
                          ),
                        const SizedBox(height: 8),
                        Text(
                          point.month,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Wrap(
          spacing: 16,
          runSpacing: 8,
          children: [
            _LegendChip(label: 'Rössing', color: Color(0xFFFF6B6B)),
            _LegendChip(label: 'Husab', color: Color(0xFF4ECDC4)),
          ],
        ),
      ],
    );
  }
}

class _LegendChip extends StatelessWidget {
  const _LegendChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
                color: color, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 8),
        Text(label),
      ],
    );
  }
}

class _SimpleLineCard extends StatelessWidget {
  const _SimpleLineCard({required this.title, required this.rows});

  final String title;
  final List<String> rows;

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
          for (final row in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                row,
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

class _EnvironmentCard extends StatelessWidget {
  const _EnvironmentCard({
    required this.title,
    required this.value,
    required this.note,
  });

  final String title;
  final String value;
  final String note;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: PortalColors.brandPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          note,
          style: const TextStyle(color: PortalColors.textSoft, height: 1.35),
        ),
      ],
    );
  }
}

class _ProductionPoint {
  const _ProductionPoint(
      {required this.month, required this.rossing, required this.husab});

  final String month;
  final int rossing;
  final int husab;
}

class _PricePoint {
  const _PricePoint(
      {required this.date,
      required this.spotPrice,
      required this.contractPrice});

  final String date;
  final int spotPrice;
  final int contractPrice;
}

class _ExportSlice {
  const _ExportSlice(
      {required this.label, required this.value, required this.color});

  final String label;
  final int value;
  final Color color;
}

class _EmploymentPoint {
  const _EmploymentPoint(
      {required this.year, required this.direct, required this.indirect});

  final String year;
  final int direct;
  final int indirect;
}
