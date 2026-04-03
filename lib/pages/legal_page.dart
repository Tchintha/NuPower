import 'package:flutter/material.dart';

import '../ui/portal_components.dart';
import '../ui/portal_design.dart';

class LegalPage extends StatelessWidget {
  const LegalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration:
            const BoxDecoration(gradient: PortalGradients.pageBackground),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: const [
            PortalSectionHeroCard(
              title: 'Legal and Governance',
              description:
                  'Compliance, licensing, and responsible oversight for uranium exploration, production, and public engagement.',
            ),
            SizedBox(height: 18),
            PortalStatusNotice(
              text:
                  'This mobile view summarizes the site\'s legal and governance topics in readable cards.',
            ),
            SizedBox(height: 18),
            _SectionCard(
              title: 'Licensing and compliance',
              items: [
                'Exploration and production activities require clear permits and oversight.',
                'Operators must follow environmental and safety regulations throughout the project lifecycle.',
                'Reporting duties help maintain transparency with communities and regulators.',
              ],
            ),
            SizedBox(height: 12),
            _SectionCard(
              title: 'Community and environmental duties',
              items: [
                'Impact assessment and mitigation plans are part of responsible project delivery.',
                'Water, waste, and radiation controls protect nearby communities and ecosystems.',
                'Meaningful consultation supports long-term trust and shared understanding.',
              ],
            ),
            SizedBox(height: 12),
            _SectionCard(
              title: 'Regulatory priorities',
              items: [
                'Clear governance helps balance economic value with public safety.',
                'Transparent standards reduce uncertainty for investors and operators.',
                'Long-term sustainability depends on consistent enforcement and review.',
              ],
            ),
          ],
        ),
      ),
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
