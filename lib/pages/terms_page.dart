import 'package:flutter/material.dart';

import '../ui/portal_components.dart';
import '../ui/portal_design.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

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
              title: 'Terms of Use',
              description:
                  'The rules that govern how the portal and its learning resources can be used.',
            ),
            SizedBox(height: 18),
            PortalStatusNotice(
              text:
                  'This mobile version summarizes the important terms without removing the core legal meaning.',
            ),
            SizedBox(height: 18),
            _TermsSectionCard(
              title: 'Acceptance and license',
              items: [
                'Using the website means you accept the terms and conditions.',
                'Content is provided for personal, non-commercial viewing only.',
                'Materials may not be copied, modified, or redistributed without permission.',
              ],
            ),
            SizedBox(height: 12),
            _TermsSectionCard(
              title: 'Educational content',
              items: [
                'Materials are informational and should be verified before operational use.',
                'The portal does not replace professional guidance for mining, safety, or legal decisions.',
                'Users should treat examples and explanations as educational support.',
              ],
            ),
            SizedBox(height: 12),
            _TermsSectionCard(
              title: 'User conduct',
              items: [
                'Do not upload harmful, offensive, or illegal material.',
                'Do not interfere with website security or functionality.',
                'Respect applicable laws and regulations when using the platform.',
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TermsSectionCard extends StatelessWidget {
  const _TermsSectionCard({required this.title, required this.items});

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
