import 'package:flutter/material.dart';

import '../ui/portal_design.dart';

class UpdatesPage extends StatefulWidget {
  const UpdatesPage({super.key});

  @override
  State<UpdatesPage> createState() => _UpdatesPageState();
}

class _UpdatesPageState extends State<UpdatesPage> {
  String searchTerm = '';

  final industryUpdates = const [
    _UpdateItem(
      title: 'IAEA celebrates 80 years of nuclear technology',
      summary:
          'The agency highlighted decades of peaceful nuclear applications, including medical isotopes and power generation.',
      source: 'IAEA News',
      date: '2024-12-15',
      category: 'Industry',
      priority: 'high',
      linkLabel: 'Read more',
    ),
    _UpdateItem(
      title: 'Namibia uranium institute reports production data',
      summary:
          'Latest quarterly figures show continued stability in uranium output from major Namibian mines.',
      source: 'Namibia Uranium Institute',
      date: '2024-11-28',
      category: 'Production',
      priority: 'high',
      linkLabel: 'Read more',
    ),
    _UpdateItem(
      title: 'World Nuclear Association updates uranium market report',
      summary:
          'Global uranium supply and demand projections indicate steady growth in nuclear power development worldwide.',
      source: 'World Nuclear Association',
      date: '2024-11-20',
      category: 'Market',
      priority: 'medium',
      linkLabel: 'Read more',
    ),
    _UpdateItem(
      title: 'Nuclear Energy Agency publishes mining guidelines',
      summary:
          'Updated best practices focus on environmental protection and community engagement in uranium mining.',
      source: 'OECD-NEA',
      date: '2024-11-10',
      category: 'Environment',
      priority: 'medium',
      linkLabel: 'Read more',
    ),
  ];

  final marketUpdates = const [
    _MarketItem(
      title: 'Uranium futures show bullish momentum',
      price: r'$78.50',
      change: '+2.3%',
      date: '2025-01-15',
      volume: '2.4M lbs',
    ),
    _MarketItem(
      title: 'Long-term contract prices rise',
      price: r'$85.00',
      change: '+5.1%',
      date: '2025-01-14',
      volume: '15.6M lbs',
    ),
    _MarketItem(
      title: 'Chinese utilities increase uranium purchases',
      price: r'$79.25',
      change: '+1.8%',
      date: '2025-01-13',
      volume: '8.2M lbs',
    ),
  ];

  final namibiaUpdates = const [
    _UpdateItem(
      title: 'Nuclear medicine initiatives under development',
      summary:
          'Information not yet fully confirmed: potential partnership discussions with the IAEA for medical isotope production.',
      source: 'Potential',
      date: '2024-10-15',
      category: 'Healthcare',
      priority: 'potential',
      linkLabel: 'Unconfirmed',
    ),
    _UpdateItem(
      title: 'Mining skills development programs',
      summary:
          'Information not yet fully confirmed: proposed training facilities for uranium mining professionals in coastal regions.',
      source: 'Potential',
      date: '2024-09-22',
      category: 'Education',
      priority: 'potential',
      linkLabel: 'Unconfirmed',
    ),
    _UpdateItem(
      title: 'Environmental monitoring enhancements',
      summary:
          'Information not yet fully confirmed: planned upgrades to radiation monitoring systems at mining operations.',
      source: 'Potential',
      date: '2024-08-18',
      category: 'Environment',
      priority: 'potential',
      linkLabel: 'Unconfirmed',
    ),
  ];

  final technicalUpdates = const [
    _UpdateItem(
      title: 'Artificial intelligence transforms mining operations',
      summary:
          'Machine learning applications in ore grade prediction and equipment maintenance are improving mining efficiency globally.',
      source: 'Mining Tech',
      date: '2024-12-08',
      category: 'AI',
      priority: 'medium',
      linkLabel: 'Read more',
    ),
    _UpdateItem(
      title: 'Autonomous vehicle technology in mining advances',
      summary:
          'Self-driving haul trucks and drilling equipment continue to improve safety and operational efficiency.',
      source: 'Mining Technology',
      date: '2024-11-25',
      category: 'Automation',
      priority: 'medium',
      linkLabel: 'Read more',
    ),
    _UpdateItem(
      title: 'IoT sensors revolutionize mine monitoring',
      summary:
          'Internet of Things devices provide real-time data on equipment performance, environmental conditions, and worker safety.',
      source: 'Mining Technology',
      date: '2024-11-05',
      category: 'IoT',
      priority: 'medium',
      linkLabel: 'Read more',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final query = searchTerm.trim().toLowerCase();
    final filteredIndustry = industryUpdates
        .where(
          (update) =>
              update.title.toLowerCase().contains(query) ||
              update.summary.toLowerCase().contains(query),
        )
        .toList(growable: false);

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
                    'Industry Updates',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Stay informed with the latest developments in Namibia\'s uranium mining sector and the wider nuclear industry.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.92),
                          height: 1.45,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              onChanged: (value) => setState(() => searchTerm = value),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search_rounded),
                hintText: 'Search updates...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 18),
            const _SectionHeader(title: 'Latest Industry News'),
            const SizedBox(height: 12),
            for (final update in filteredIndustry) ...[
              _UpdateCard(item: update),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 8),
            const _SectionHeader(title: 'Market Intelligence'),
            const SizedBox(height: 12),
            for (final item in marketUpdates) ...[
              _MarketCard(item: item),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 8),
            const _SectionHeader(title: 'Namibia Developments'),
            const SizedBox(height: 12),
            const _WarningBanner(),
            const SizedBox(height: 12),
            for (final update in namibiaUpdates) ...[
              _UpdateCard(item: update, showUnconfirmed: true),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 8),
            const _SectionHeader(title: 'Technology Watch'),
            const SizedBox(height: 12),
            for (final update in technicalUpdates) ...[
              _UpdateCard(item: update),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
    );
  }
}

class _WarningBanner extends StatelessWidget {
  const _WarningBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E6),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFFFD5A8)),
      ),
      child: const Text(
        'Some Namibia-focused items are preliminary and should be treated as unconfirmed until validated by official sources.',
        style: TextStyle(
          color: Color(0xFF8A5A18),
          height: 1.35,
        ),
      ),
    );
  }
}

class _UpdateCard extends StatelessWidget {
  const _UpdateCard({required this.item, this.showUnconfirmed = false});

  final _UpdateItem item;
  final bool showUnconfirmed;

  @override
  Widget build(BuildContext context) {
    final isPotential = item.priority == 'potential';
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color:
              isPotential ? const Color(0xFFFFD5A8) : const Color(0x1A0A6C63),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Pill(text: item.category, color: const Color(0xFFE6F4F1)),
              _Pill(
                text: item.priority,
                color: isPotential
                    ? const Color(0xFFFFF3E6)
                    : const Color(0xFFEAF4F2),
              ),
              if (showUnconfirmed)
                const _Pill(
                  text: 'Unconfirmed',
                  color: Color(0xFFFFF3E6),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            item.title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          Text(
            item.summary,
            style: const TextStyle(
              color: PortalColors.textSoft,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Source: ${item.source}',
                style: const TextStyle(
                  color: PortalColors.textSoft,
                  fontSize: 12.5,
                ),
              ),
              Text(
                item.date,
                style: const TextStyle(
                  color: PortalColors.textSoft,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MarketCard extends StatelessWidget {
  const _MarketCard({required this.item});

  final _MarketItem item;

  @override
  Widget build(BuildContext context) {
    final positive = item.change.startsWith('+');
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 6),
                Text(
                  item.date,
                  style: const TextStyle(
                    color: PortalColors.textSoft,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                item.price,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
              ),
              Text(
                item.change,
                style: TextStyle(
                  color: positive
                      ? const Color(0xFF198754)
                      : const Color(0xFFB42318),
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                'Vol: ${item.volume}',
                style: const TextStyle(
                  color: PortalColors.textSoft,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: PortalColors.textSoft,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _UpdateItem {
  const _UpdateItem({
    required this.title,
    required this.summary,
    required this.source,
    required this.date,
    required this.category,
    required this.priority,
    required this.linkLabel,
  });

  final String title;
  final String summary;
  final String source;
  final String date;
  final String category;
  final String priority;
  final String linkLabel;
}

class _MarketItem {
  const _MarketItem({
    required this.title,
    required this.price,
    required this.change,
    required this.date,
    required this.volume,
  });

  final String title;
  final String price;
  final String change;
  final String date;
  final String volume;
}
