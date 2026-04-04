import 'package:flutter/material.dart';

import '../ui/portal_components.dart';
import '../ui/portal_design.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.onNavigateByTitle});

  final ValueChanged<String>? onNavigateByTitle;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const List<_SearchResult> _searchData = [
    _SearchResult(
      title: 'Floating Solar (FPV)',
      description:
          'Solar arrays deployed on reservoirs and dams for clean power.',
      pageTitle: 'Mining',
    ),
    _SearchResult(
      title: 'Floating Wind',
      description: 'Offshore floating turbines for deep-water wind resources.',
      pageTitle: 'Mining',
    ),
    _SearchResult(
      title: 'Nuclear Quiz',
      description: 'Interactive knowledge checks in the kids section.',
      pageTitle: 'Kids',
    ),
    _SearchResult(
      title: 'Technology Report',
      description: 'Overview of AI and decision support for floating plants.',
      pageTitle: 'Technology',
    ),
    _SearchResult(
      title: 'Production Dashboard',
      description: 'Live charts, trends, and production indicators.',
      pageTitle: 'Dashboards',
    ),
    _SearchResult(
      title: 'Safety Protocols',
      description: 'Workplace and environmental safety controls.',
      pageTitle: 'Safety',
    ),
    _SearchResult(
      title: 'NuChat Assistant',
      description: 'AI-powered assistant for floating energy and safety questions.',
      pageTitle: 'NuChat',
    ),
  ];

  final TextEditingController _searchController = TextEditingController();
  List<_SearchResult> _results = const [];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_runSearch);
  }

  @override
  void dispose() {
    _searchController.removeListener(_runSearch);
    _searchController.dispose();
    super.dispose();
  }

  void _runSearch() {
    final query = _searchController.text.trim().toLowerCase();
    if (query.length < 3) {
      setState(() => _results = const []);
      return;
    }

    final filtered = _searchData
        .where(
          (entry) =>
              entry.title.toLowerCase().contains(query) ||
              entry.description.toLowerCase().contains(query),
        )
        .take(6)
        .toList(growable: false);

    setState(() => _results = filtered);
  }

  void _openMapDialog() {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: const Color(0xFF081E26),
        insetPadding: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Interactive Site Map',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Namibian coastal and dam locations with floating-energy markers.',
                style: TextStyle(color: Color(0xFFB8CED5)),
              ),
              const SizedBox(height: 14),
              Container(
                height: 190,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0A3F4A), Color(0xFF134F5C)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Stack(
                  children: [
                    Positioned(
                      left: 26,
                      top: 52,
                      child: PortalMapPin(label: 'Walvis Bay'),
                    ),
                    Positioned(
                      right: 30,
                      top: 38,
                      child: PortalMapPin(label: 'Luderitz'),
                    ),
                    Positioned(
                      left: 86,
                      bottom: 34,
                      child: PortalMapPin(label: 'Hardap Dam'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Close Map'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showVideoMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Video library module will be connected in the next parity step.',
        ),
      ),
    );
  }

  void _handleSearchSelection(_SearchResult result) {
    _searchController.clear();
    widget.onNavigateByTitle?.call(result.pageTitle);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: const BoxDecoration(gradient: PortalGradients.pageBackground),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Stack(
                children: [
                  SizedBox(
                    height: 470,
                    width: double.infinity,
                    child: Image.asset(
                      'assets/images/uranium-hero.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    height: 470,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xE6151E23), Color(0xB01B2D34)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),
                  ),
                  Container(
                    height: 470,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.transparent, Color(0xCC0F171B)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0x3315D9AA),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: const Color(0x5515D9AA)),
                          ),
                          child: const Text(
                            'Namibia Floating Energy Portal',
                            style: TextStyle(
                              color: Color(0xFFE9F7F4),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        RichText(
                          text: TextSpan(
                            style: textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              height: 1.05,
                            ),
                            children: const [
                              TextSpan(text: 'Namibia\'s\n'),
                              TextSpan(
                                text: 'Floating Energy',
                                style: TextStyle(
                                    color: PortalColors.brandHighlight),
                              ),
                              TextSpan(text: ' Future'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Discover floating solar, offshore wind, and floating nuclear pathways for Namibia. Explore implementation examples, deployment options, and safety-focused planning.',
                          style: TextStyle(
                            color: PortalColors.textSoftLight,
                            height: 1.45,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          runSpacing: 10,
                          spacing: 10,
                          children: [
                            FilledButton.icon(
                              style: FilledButton.styleFrom(
                                backgroundColor: PortalColors.brandAccent,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: _openMapDialog,
                              icon: const Icon(Icons.map_rounded),
                              label: const Text('Explore Interactive Map'),
                            ),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side:
                                    const BorderSide(color: Color(0x66FFFFFF)),
                              ),
                              onPressed: () =>
                                  widget.onNavigateByTitle?.call('Education'),
                              icon: const Icon(Icons.menu_book_rounded),
                              label: const Text('Start Learning'),
                            ),
                            TextButton.icon(
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.white,
                              ),
                              onPressed: _showVideoMessage,
                              icon: const Icon(Icons.play_circle_fill_rounded),
                              label: const Text('Watch Introduction'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        const _HeroStatsGrid(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search floating technologies, safety, and deployment...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: _searchController.clear,
                        icon: const Icon(Icons.close_rounded),
                      ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            if (_results.isNotEmpty) ...[
              const SizedBox(height: 8),
              Card(
                margin: EdgeInsets.zero,
                elevation: 2,
                child: Column(
                  children: _results
                      .map(
                        (result) => ListTile(
                          title: Text(result.title),
                          subtitle: Text(result.description),
                          trailing: Text(
                            result.pageTitle,
                            style: const TextStyle(
                              color: PortalColors.brandPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          onTap: () => _handleSearchSelection(result),
                        ),
                      )
                      .toList(growable: false),
                ),
              ),
            ],
            const SizedBox(height: 28),
            Text(
              'Understanding Floating Energy for Namibia',
              style: textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            const Text(
              'From dam-based floating solar to long-term floating nuclear options. Explore practical pathways with local relevance and global context.',
              style: TextStyle(height: 1.45, color: PortalColors.textSoftDark),
            ),
            const SizedBox(height: 16),
            StaggeredListAnimation(
              itemDelay: const Duration(milliseconds: 80),
              duration: const Duration(milliseconds: 500),
              children: [
                GridView.count(
                  crossAxisCount: MediaQuery.of(context).size.width >= 760 ? 3 : 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.15,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _EnhancedFeatureCard(
                      icon: Icons.place_rounded,
                      title: 'Strategic Sites',
                      description:
                          'Walvis Bay, Luderitz, and dam locations for phased rollout.',
                      onTap: () => widget.onNavigateByTitle?.call('Mining'),
                    ),
                    _EnhancedFeatureCard(
                      icon: Icons.hub_rounded,
                      title: 'Technology Types',
                      description:
                          'Floating solar, floating wind, powership, and floating nuclear.',
                      onTap: () => widget.onNavigateByTitle?.call('Mining'),
                    ),
                    _EnhancedFeatureCard(
                      icon: Icons.bolt_rounded,
                      title: 'Energy Security',
                      description:
                          'Reliable baseload and flexible generation planning options.',
                      onTap: () => widget.onNavigateByTitle?.call('Education'),
                    ),
                    _EnhancedFeatureCard(
                      icon: Icons.eco_rounded,
                      title: 'Sustainability',
                      description:
                          'Environmental protection and mine rehabilitation strategies.',
                      onTap: () => widget.onNavigateByTitle?.call('Safety'),
                    ),
                    _EnhancedFeatureCard(
                      icon: Icons.people_alt_rounded,
                      title: 'Skills and Jobs',
                      description:
                          'Workforce development for marine, power, and nuclear safety roles.',
                      onTap: () => widget.onNavigateByTitle?.call('Mining'),
                    ),
                    _EnhancedFeatureCard(
                      icon: Icons.trending_up_rounded,
                      title: 'Economic Pathways',
                      description:
                          'Cost, resilience, and long-term competitiveness considerations.',
                      onTap: () => widget.onNavigateByTitle?.call('Market'),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: PortalGradients.quickFacts,
                boxShadow: PortalShadows.mediumList,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Facts About Floating Power',
                    style: textTheme.titleLarge?.copyWith(
                      color: PortalColors.quickFactsText,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 14),
                  GridView(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1.55,
                    ),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: const [
                      PortalFactTile(value: '4', label: 'Floating technology types'),
                      PortalFactTile(value: '3', label: 'Namibia priority locations'),
                      PortalFactTile(value: '2', label: 'Near-term options (dam + coastal)'),
                      PortalFactTile(value: '1', label: 'Long-term nuclear pathway'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const PortalFooterSection(),
          ],
        ),
      ),
    );
  }
}


class _HeroStatsGrid extends StatelessWidget {
  const _HeroStatsGrid();

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: MediaQuery.of(context).size.width >= 700 ? 3 : 1,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 2.25,
      children: const [
        PortalHeroStatCard(
            value: '24/7', label: 'Baseload potential with floating nuclear'),
        PortalHeroStatCard(
            value: '4', label: 'Floating power technology families'),
        PortalHeroStatCard(value: '3', label: 'Priority deployment zones in Namibia'),
      ],
    );
  }
}

class _SearchResult {
  const _SearchResult({
    required this.title,
    required this.description,
    required this.pageTitle,
  });

  final String title;
  final String description;
  final String pageTitle;
}

class _EnhancedFeatureCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback? onTap;

  const _EnhancedFeatureCard({
    required this.icon,
    required this.title,
    required this.description,
    this.onTap,
  });

  @override
  State<_EnhancedFeatureCard> createState() => _EnhancedFeatureCardState();
}

class _EnhancedFeatureCardState extends State<_EnhancedFeatureCard> {
  @override
  Widget build(BuildContext context) {
    return InteractiveCard(
      elevation: 6,
      backgroundColor: Colors.white,
      onTap: widget.onTap ?? () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Learn more about ${widget.title}'),
            duration: const Duration(milliseconds: 800),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: PortalGradients.featureIcon,
            ),
            child: Icon(widget.icon, color: Colors.white, size: 18),
          ),
          const SizedBox(height: 10),
          Text(
            widget.title,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Expanded(
            child: Text(
              widget.description,
              style: const TextStyle(
                color: PortalColors.textSoft,
                fontSize: 11.5,
                height: 1.3,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
