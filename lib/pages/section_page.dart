import 'package:flutter/material.dart';

import '../ui/portal_components.dart';
import '../ui/portal_design.dart';

class SectionPage extends StatelessWidget {
  const SectionPage({
    super.key,
    required this.title,
    required this.description,
    required this.highlights,
  });

  final String title;
  final String description;
  final List<String> highlights;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration:
            const BoxDecoration(gradient: PortalGradients.pageBackground),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            PortalSectionHeroCard(title: title, description: description),
            const SizedBox(height: 18),
            for (final item in highlights) PortalHighlightCard(text: item),
            const SizedBox(height: 4),
            const PortalStatusNotice(
              text:
                  'Mobile-native parity in progress: this section now runs with Flutter widgets instead of WebView content.',
            ),
          ],
        ),
      ),
    );
  }
}
