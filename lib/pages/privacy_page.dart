import 'package:flutter/material.dart';

import '../ui/portal_components.dart';
import '../ui/portal_design.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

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
              title: 'Privacy Policy',
              description:
                  'How the portal collects, uses, stores, and protects information shared by users.',
            ),
            SizedBox(height: 18),
            PortalStatusNotice(
              text:
                  'The mobile layout keeps the policy readable while preserving the important sections from the website.',
            ),
            SizedBox(height: 18),
            _PrivacySectionCard(
              title: 'Information we collect',
              items: [
                'Contact details provided through forms and subscriptions.',
                'Educational progress, quiz results, and usage analytics.',
                'Device and browser information used to improve the experience.',
              ],
            ),
            SizedBox(height: 12),
            _PrivacySectionCard(
              title: 'How we use information',
              items: [
                'Deliver educational content and track learning progress.',
                'Send updates, support replies, and important notifications.',
                'Improve reliability, performance, and usability across devices.',
              ],
            ),
            SizedBox(height: 12),
            _PrivacySectionCard(
              title: 'Sharing and security',
              items: [
                'Information is not sold or traded without consent.',
                'Access is limited to trusted service providers and educational partners.',
                'Security controls help protect personal data from unauthorized access.',
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PrivacySectionCard extends StatelessWidget {
  const _PrivacySectionCard({required this.title, required this.items});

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
