import 'package:flutter/material.dart';

import '../ui/portal_components.dart';
import '../ui/portal_design.dart';
import '../ui/portal_market_components.dart';

class MarketPage extends StatelessWidget {
  const MarketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: PortalGradients.pageBackground),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            const PortalSectionHeroCard(
              title: 'Uranium Market Analysis',
              description:
                  'Track live-style market signals, pricing trends, import-export flows, and strategic comparison across key energy minerals.',
            ),
            const SizedBox(height: 14),
            StaggeredListAnimation(
              itemDelay: const Duration(milliseconds: 100),
              duration: const Duration(milliseconds: 500),
              children: [
                GridView(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 1.35,
                  ),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    AnimatedMetricCard(
                      value: '\$74.50/lb',
                      label: 'U3O8 Spot Price',
                      icon: Icons.attach_money_rounded,
                      accentColor: PortalColors.success,
                    ),
                    AnimatedMetricCard(
                      value: '162K lbs',
                      label: '24h Volume',
                      icon: Icons.show_chart_rounded,
                      accentColor: PortalColors.info,
                    ),
                    AnimatedMetricCard(
                      value: '\$73.20/lb',
                      label: 'Namibia Price',
                      icon: Icons.public_rounded,
                      accentColor: PortalColors.warning,
                    ),
                    AnimatedMetricCard(
                      value: '+20%',
                      label: 'Demand Trend',
                      icon: Icons.trending_up_rounded,
                      accentColor: PortalColors.brandAccent,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Top Export Destinations',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            StaggeredListAnimation(
              itemDelay: const Duration(milliseconds: 80),
              duration: const Duration(milliseconds: 500),
              children: [
                Column(
                  children: const [
                    MarketDestinationCard(
                      country: 'China',
                      value: '\$432.1M',
                      volume: '2,387 tonnes',
                      share: '43.8%',
                      growth: '+18.2%',
                      description:
                          'Primary destination for nuclear fuel cycle supply.',
                    ),
                    SizedBox(height: 10),
                    MarketDestinationCard(
                      country: 'France',
                      value: '\$198.7M',
                      volume: '1,098 tonnes',
                      share: '20.3%',
                      growth: '+8.1%',
                      description:
                          'European enrichment and nuclear fuel processing demand.',
                    ),
                    SizedBox(height: 10),
                    MarketDestinationCard(
                      country: 'United Kingdom',
                      value: '\$156.3M',
                      volume: '864 tonnes',
                      share: '16.0%',
                      growth: '+5.9%',
                      description:
                          'Strong conversion and services-linked procurement.',
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Import Categories (Technology & Equipment)',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            GridView(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1.05,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                MarketCategoryCard(
                  category: 'Mining Equipment',
                  value: '\$45.6M',
                  share: '36.8%',
                  description: 'Heavy machinery, processing, and haul systems.',
                ),
                MarketCategoryCard(
                  category: 'Nuclear Technology',
                  value: '\$32.1M',
                  share: '25.9%',
                  description:
                      'Radiation instrumentation and monitoring systems.',
                ),
                MarketCategoryCard(
                  category: 'Chemical Reagents',
                  value: '\$18.4M',
                  share: '14.9%',
                  description:
                      'Leaching, solvent extraction, and treatment chemistry.',
                ),
                MarketCategoryCard(
                  category: 'Safety Equipment',
                  value: '\$14.7M',
                  share: '11.9%',
                  description:
                      'Protective equipment and operational safety hardware.',
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Element Market Comparison',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            const MarketElementComparisonCard(
              name: 'Uranium',
              marketSize: '\$7.2B',
              avgPrice: '\$48.50/lb',
              growth: '+12%',
              driver: 'Nuclear buildout and fuel security policies.',
            ),
            const SizedBox(height: 10),
            const MarketElementComparisonCard(
              name: 'Lithium',
              marketSize: '\$6.1B',
              avgPrice: '\$24,000/tonne',
              growth: '+25%',
              driver: 'EV battery demand and energy storage expansion.',
            ),
            const SizedBox(height: 10),
            const MarketElementComparisonCard(
              name: 'Cobalt',
              marketSize: '\$5.8B',
              avgPrice: '\$32,000/tonne',
              growth: '+18%',
              driver: 'Battery chemistry and strategic supply diversification.',
            ),
            const SizedBox(height: 6),
            const PortalStatusNotice(
              text:
                  'Market is now a dedicated native parity page. Next iteration can add interactive charts, historical toggles, and downloadable market briefs.',
            ),
          ],
        ),
      ),
    );
  }
}
