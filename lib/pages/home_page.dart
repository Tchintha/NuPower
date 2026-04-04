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
      description:
          'AI-powered assistant for floating energy and safety questions.',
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
        child: SizedBox(
          width: 560,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: SingleChildScrollView(
              child: Column(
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
                  const SizedBox(height: 12),
                  const _MapSiteCard(
                    title: 'Walvis Bay (Coastal Hub)',
                    detail:
                        'Strong port infrastructure and demand center suitability for staged floating thermal and future floating nuclear scenarios.',
                  ),
                  const SizedBox(height: 8),
                  const _MapSiteCard(
                    title: 'Luderitz (Long-Term Wind/FNPP)',
                    detail:
                        'High wind potential and strategic coastal position for future hybrid offshore systems and industrial load growth.',
                  ),
                  const SizedBox(height: 8),
                  const _MapSiteCard(
                    title: 'Hardap Dam (Near-Term FPV)',
                    detail:
                        'Floating solar candidate with co-benefit of reduced evaporation, useful for water-stressed planning.',
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Quick Technology Comparison',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const _MapCompareRow(
                    tech: 'Floating Solar',
                    speed: 'Fast',
                    reliability: 'Medium',
                    fit: 'High (dams)',
                  ),
                  const _MapCompareRow(
                    tech: 'Floating Wind',
                    speed: 'Medium',
                    reliability: 'Medium',
                    fit: 'High (coast)',
                  ),
                  const _MapCompareRow(
                    tech: 'Floating Nuclear',
                    speed: 'Slow',
                    reliability: 'Very High',
                    fit: 'High (long-term)',
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Color(0x55FFFFFF)),
                          ),
                          onPressed: () {
                            Navigator.of(context).pop();
                            widget.onNavigateByTitle?.call('Mining');
                          },
                          icon: const Icon(Icons.layers_rounded),
                          label: const Text('View Full Site Analysis'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      FilledButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openLearningSheet() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Start Learning: Floating Power in Namibia',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Choose a learning path and jump directly to the section with practical content.',
                  style: TextStyle(color: PortalColors.textSoft),
                ),
                const SizedBox(height: 12),
                const _LearningTrackCard(
                  title: 'Path 1: Basics',
                  detail:
                      'Understand floating solar, wind, and floating nuclear concepts and where each fits in the power mix.',
                ),
                const SizedBox(height: 8),
                const _LearningTrackCard(
                  title: 'Path 2: Namibia Sites',
                  detail:
                      'Review Walvis Bay, Luderitz, and dam opportunities with deployment constraints and advantages.',
                ),
                const SizedBox(height: 8),
                const _LearningTrackCard(
                  title: 'Path 3: Safety and Governance',
                  detail:
                      'Study regulation, emergency readiness, marine monitoring, and long-term public trust requirements.',
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                        widget.onNavigateByTitle?.call('Education');
                      },
                      icon: const Icon(Icons.menu_book_rounded),
                      label: const Text('Open Education'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                        widget.onNavigateByTitle?.call('Mining');
                      },
                      icon: const Icon(Icons.layers_rounded),
                      label: const Text('Open Site Content'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                        widget.onNavigateByTitle?.call('Simulatios');
                      },
                      icon: const Icon(Icons.power_settings_new_rounded),
                      label: const Text('Open Simulatios'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                        widget.onNavigateByTitle?.call('NuChat');
                      },
                      icon: const Icon(Icons.chat_rounded),
                      label: const Text('Ask NuChat'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openIntroPage() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => IntroPage(onNavigateByTitle: widget.onNavigateByTitle),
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
                            style: textTheme.headlineSmall?.copyWith(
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
                              onPressed: _openLearningSheet,
                              icon: const Icon(Icons.menu_book_rounded),
                              label: const Text('Start Learning'),
                            ),
                            TextButton.icon(
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.white,
                              ),
                              onPressed: _openIntroPage,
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
                hintText:
                    'Search floating technologies, safety, and deployment...',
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
                  crossAxisCount:
                      MediaQuery.of(context).size.width >= 760 ? 3 : 2,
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
                    'Floating Power Intelligence Snapshot',
                    style: textTheme.titleLarge?.copyWith(
                      fontSize: 18,
                      color: PortalColors.quickFactsText,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Floating systems can be rolled out in phases. Namibia can start with dam-based floating solar, expand to coastal hybrid systems, and only then evaluate floating nuclear after regulatory and grid readiness milestones are met.',
                    style: TextStyle(
                      color: PortalColors.quickFactsText,
                      height: 1.4,
                      fontSize: 12.5,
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
                      PortalFactTile(
                          value: '4', label: 'Floating technology types'),
                      PortalFactTile(
                          value: '3', label: 'Namibia priority locations'),
                      PortalFactTile(
                          value: '2',
                          label: 'Near-term options (dam + coastal)'),
                      PortalFactTile(
                          value: '1', label: 'Long-term nuclear pathway'),
                      PortalFactTile(
                          value: '24/7',
                          label: 'Baseload potential (floating nuclear)'),
                      PortalFactTile(
                          value: 'High',
                          label: 'Coastal wind resource potential'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const _DeepFactCard(
                    title: 'Deployment Sequence That Reduces Risk',
                    body:
                        'Phase 1 prioritizes floating solar on dams for fast learning and visible impact. Phase 2 adds coastal hybrid assets and storage. Phase 3 evaluates floating nuclear only when licensing institutions, emergency response capacity, and transmission infrastructure are ready.',
                  ),
                  const SizedBox(height: 8),
                  const _DeepFactCard(
                    title: 'What Usually Decides Success',
                    body:
                        'Successful programs align technology choice to site conditions, protect marine ecosystems with continuous monitoring, train local operators early, and maintain transparent public communication about costs, safety, and timelines.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Concept Visuals',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            const _ConceptImageCard(
              imagePath: 'assets/images/floating-solar-concept.jpg',
              title: 'Floating Solar (FPV)',
              caption:
                  'Solar modules mounted on floating structures, suited for reservoir deployment.',
            ),
            const SizedBox(height: 8),
            const _ConceptImageCard(
              imagePath: 'assets/images/floating-wind-concept.jpg',
              title: 'Floating Wind',
              caption:
                  'Offshore floating turbine concept for deeper-water wind resources.',
            ),
            const SizedBox(height: 8),
            const _ConceptImageCard(
              imagePath: 'assets/images/floating-nuclear-concept.jpg',
              title: 'Floating Nuclear Platform',
              caption:
                  'Reference visual of a floating nuclear installation for baseload context.',
            ),
            const SizedBox(height: 20),
            Text(
              'FPU and Floating Plant Comparison',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            const _ComparisonInfoCard(
              title: 'Floating Solar (FPV)',
              summary:
                  'Best near-term option for Namibian dams with high irradiance and water-saving benefits.',
              metrics:
                  'Deployment speed: Fast | Baseload strength: Low | Emissions: Very Low | Local fit: High',
            ),
            const SizedBox(height: 8),
            const _ComparisonInfoCard(
              title: 'Floating Wind',
              summary:
                  'Strong long-term coastal option, especially where deeper waters limit fixed-bottom offshore wind.',
              metrics:
                  'Deployment speed: Medium | Baseload strength: Medium | Emissions: Very Low | Local fit: Medium-High',
            ),
            const SizedBox(height: 8),
            const _ComparisonInfoCard(
              title: 'Floating Nuclear (SMR/FNPP)',
              summary:
                  'High-reliability low-carbon baseload option requiring robust regulation, financing, and emergency planning.',
              metrics:
                  'Deployment speed: Slow | Baseload strength: Very High | Emissions: Low | Local fit: High (long-term)',
            ),
            const SizedBox(height: 20),
            Text(
              'Namibia: Opportunities and Risks',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            const _OpportunityRiskCard(
              title: 'High-Value Opportunities',
              color: Color(0xFF1D7F5A),
              points: [
                'Reduce pressure on imported electricity with phased floating deployment.',
                'Use dam-based floating solar to conserve land and reduce evaporation.',
                'Build a technical workforce in marine operations, safety, and digital monitoring.',
                'Create resilient coastal energy hubs supporting desalination and industry.',
              ],
            ),
            const SizedBox(height: 8),
            const _OpportunityRiskCard(
              title: 'Key Risks to Manage',
              color: Color(0xFFAA4E2D),
              points: [
                'Grid and transmission upgrades can become rollout bottlenecks.',
                'Marine ecosystem impacts require continuous baseline and operational monitoring.',
                'Floating nuclear requires strong independent regulation and clear emergency protocols.',
                'Financing structures must avoid high long-term tariff pressure on consumers.',
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Recommended Phased Plan',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            const _PhaseStepCard(
              phase: '2026-2028',
              action:
                  'Deploy floating solar pilots on priority dams and establish marine site baseline studies.',
            ),
            const _PhaseStepCard(
              phase: '2028-2031',
              action:
                  'Expand hybrid coastal projects with storage and strengthen grid interconnections near demand centers.',
            ),
            const _PhaseStepCard(
              phase: '2031+',
              action:
                  'Advance floating nuclear feasibility, licensing readiness, and public consultation before commitment.',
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
        PortalHeroStatCard(
            value: '3', label: 'Priority deployment zones in Namibia'),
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
      backgroundColor: const Color(0xFF102D37),
      onTap: widget.onTap ??
          () {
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
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 14,
              color: Colors.white,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Expanded(
            child: Text(
              widget.description,
              style: const TextStyle(
                color: PortalColors.textSoftLight,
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

class _MapSiteCard extends StatelessWidget {
  const _MapSiteCard({required this.title, required this.detail});

  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0x2233B6A6),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x448BE8DB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            detail,
            style: const TextStyle(
              color: Color(0xFFD2E4EA),
              height: 1.35,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _MapCompareRow extends StatelessWidget {
  const _MapCompareRow({
    required this.tech,
    required this.speed,
    required this.reliability,
    required this.fit,
  });

  final String tech;
  final String speed;
  final String reliability;
  final String fit;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0x1FFFFFFF),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              tech,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w700),
            ),
          ),
          Text(speed,
              style: const TextStyle(color: Color(0xFFCFE6EC), fontSize: 12)),
          const SizedBox(width: 10),
          Text(reliability,
              style: const TextStyle(color: Color(0xFFCFE6EC), fontSize: 12)),
          const SizedBox(width: 10),
          Text(fit,
              style: const TextStyle(color: Color(0xFFCFE6EC), fontSize: 12)),
        ],
      ),
    );
  }
}

class _LearningTrackCard extends StatelessWidget {
  const _LearningTrackCard({required this.title, required this.detail});

  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(
            detail,
            style: const TextStyle(color: PortalColors.textSoft, height: 1.35),
          ),
        ],
      ),
    );
  }
}

class _ComparisonInfoCard extends StatelessWidget {
  const _ComparisonInfoCard({
    required this.title,
    required this.summary,
    required this.metrics,
  });

  final String title;
  final String summary;
  final String metrics;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
          const SizedBox(height: 6),
          Text(summary,
              style:
                  const TextStyle(height: 1.35, color: PortalColors.textSoft)),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF7F5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              metrics,
              style: const TextStyle(
                color: PortalColors.brandPrimary,
                fontWeight: FontWeight.w700,
                fontSize: 12,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OpportunityRiskCard extends StatelessWidget {
  const _OpportunityRiskCard({
    required this.title,
    required this.color,
    required this.points,
  });

  final String title;
  final Color color;
  final List<String> points;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
            style: TextStyle(
                fontWeight: FontWeight.w800, fontSize: 16, color: color),
          ),
          const SizedBox(height: 8),
          for (final point in points)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 6,
                    height: 6,
                    decoration:
                        BoxDecoration(color: color, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      point,
                      style: const TextStyle(
                          height: 1.35, color: PortalColors.textSoft),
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

class _PhaseStepCard extends StatelessWidget {
  const _PhaseStepCard({required this.phase, required this.action});

  final String phase;
  final String action;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      width: double.infinity,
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
              color: const Color(0xFFEAF4F2),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              phase,
              style: const TextStyle(
                color: PortalColors.brandPrimary,
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              action,
              style:
                  const TextStyle(height: 1.35, color: PortalColors.textSoft),
            ),
          ),
        ],
      ),
    );
  }
}

class _DeepFactCard extends StatelessWidget {
  const _DeepFactCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3FAF8),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x330A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 13.5,
              color: PortalColors.brandPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            style: const TextStyle(
              fontSize: 12,
              color: PortalColors.textSoft,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class _ConceptImageCard extends StatelessWidget {
  const _ConceptImageCard({
    required this.imagePath,
    required this.title,
    required this.caption,
  });

  final String imagePath;
  final String title;
  final String caption;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 150,
            width: double.infinity,
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  caption,
                  style: const TextStyle(
                    color: PortalColors.textSoft,
                    fontSize: 12,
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

class IntroPage extends StatelessWidget {
  const IntroPage({super.key, this.onNavigateByTitle});

  final ValueChanged<String>? onNavigateByTitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Introduction to Floating Power'),
      ),
      body: Container(
        decoration:
            const BoxDecoration(gradient: PortalGradients.pageBackground),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: PortalGradients.brand,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'What Are FPUs and Floating Power Plants?',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Floating power plants are electricity systems installed on water instead of land. They can use solar panels, wind turbines, thermal generation, or nuclear reactors depending on the design and purpose.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.92),
                          height: 1.4,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const _IntroInfoCard(
              title: 'Why This Matters for Namibia',
              bullets: [
                'Dams support near-term floating solar with water-saving co-benefits.',
                'Coastal zones offer long-term options for floating wind and floating nuclear pathways.',
                'Phased deployment can improve energy security while reducing long-term emissions.',
              ],
            ),
            const SizedBox(height: 10),
            const _IntroInfoCard(
              title: 'Good vs Bad (At a Glance)',
              bullets: [
                'Good: land conservation, modular expansion, stronger resilience options.',
                'Good: floating nuclear can provide highly reliable baseload power.',
                'Risk: high upfront costs and complex marine maintenance.',
                'Risk: floating nuclear requires strong regulation and emergency readiness.',
              ],
            ),
            const SizedBox(height: 10),
            const _IntroInfoCard(
              title: 'Suggested Order for New Users',
              bullets: [
                'Start with Education for core concepts and terminology.',
                'Open Mining page for technology and Namibia site comparisons.',
                'Use Simulatios to test scenario options and impacts.',
                'Ask NuChat for quick explanations and follow-up questions.',
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: () {
                    onNavigateByTitle?.call('Education');
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.menu_book_rounded),
                  label: const Text('Open Education'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    onNavigateByTitle?.call('Simulatios');
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.power_settings_new_rounded),
                  label: const Text('Open Simulatios'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    onNavigateByTitle?.call('NuChat');
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.chat_rounded),
                  label: const Text('Open NuChat'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroInfoCard extends StatelessWidget {
  const _IntroInfoCard({required this.title, required this.bullets});

  final String title;
  final List<String> bullets;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
          ),
          const SizedBox(height: 8),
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
