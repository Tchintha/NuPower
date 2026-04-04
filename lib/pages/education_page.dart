import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../ui/portal_components.dart';
import '../ui/portal_design.dart';
import '../ui/portal_education_components.dart';

class EducationPage extends StatelessWidget {
  const EducationPage({super.key, this.onNavigateByTitle});

  final void Function(String pageTitle)? onNavigateByTitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: PortalGradients.pageBackground),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            const PortalSectionHeroCard(
              title: 'Educational Resources',
              description:
                  'Comprehensive learning materials for students, researchers, and anyone interested in uranium mining, energy, and sustainability.',
            ),
            const SizedBox(height: 14),
            const MiningMethodsPanel(),
            const SizedBox(height: 20),
            const Text(
              'Resource Library',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            GridView(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 2.4,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                EducationResourceCard(
                  icon: Icons.video_library_rounded,
                  title: 'Video Library',
                  category: 'Interactive',
                  items: '12 videos',
                  description:
                      'Watch documentaries about uranium mining, processing, and safety procedures.',
                ),
                EducationResourceCard(
                  icon: Icons.description_rounded,
                  title: 'Research Papers',
                  category: 'Academic',
                  items: '25+ papers',
                  description:
                      'Access peer-reviewed studies on Namibian uranium geology and economics.',
                ),
                EducationResourceCard(
                  icon: Icons.download_rounded,
                  title: 'Datasets',
                  category: 'Data',
                  items: '8 datasets',
                  description:
                      'Download production data, environmental monitoring, and geological surveys.',
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Learning Paths',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            const LearningPathCard(
              title: 'Floating Power Fundamentals',
              duration: '6-8 weeks',
              modules: 8,
              level: 'Beginner',
              description:
                  'Complete introduction to floating energy systems and how they can fit Namibia\'s energy needs.',
              topics: [
                'Introduction to floating power plants',
                'Floating solar and dam deployment basics',
                'Offshore floating wind fundamentals',
                'Floating nuclear concepts and terminology',
                'Safety, regulation, and environmental risk',
                'Grid integration and storage basics',
                'Economics and financing models',
                'Career pathways in operations and safety',
              ],
            ),
            const SizedBox(height: 10),
            const LearningPathCard(
              title: 'Strategic Namibian Deployment Sites',
              duration: '4 weeks',
              modules: 6,
              level: 'Intermediate',
              description:
                  'Detailed analysis of dam and coastal sites suitable for floating power in Namibia.',
              topics: [
                'Hardap and Naute dams for floating solar potential',
                'Walvis Bay coastal infrastructure and grid link opportunities',
                'Luderitz wind profile and long-term offshore potential',
                'Marine conditions, anchoring, and maintenance requirements',
                'Transmission constraints and upgrade priorities',
                'Community, fisheries, and environmental coexistence planning',
              ],
            ),
            const SizedBox(height: 10),
            const LearningPathCard(
              title: 'Advanced Floating Nuclear Planning',
              duration: '8 weeks',
              modules: 10,
              level: 'Professional',
              description:
                  'Comprehensive study of floating nuclear deployment planning, governance, and operations.',
              topics: [
                'SMR and floating reactor architectures',
                'International deployment case studies and lessons learned',
                'Nuclear licensing and independent oversight design',
                'Emergency preparedness and maritime security',
                'Waste handling and long-term stewardship strategy',
                'Public communication and trust building frameworks',
                'Supply chain localization and workforce training',
                'Hybrid integration with wind, solar, and storage',
                'Scenario modeling and decision-support tools',
                'Phased implementation roadmap for Namibia',
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Clean Energy and Sustainability',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            GridView(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 2.1,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                CleanEnergyCard(
                  aspect: 'Nuclear Power Generation',
                  contribution:
                      'Uranium provides 20% of global electricity without carbon emissions.',
                  impact:
                      'Prevents 2.5 billion tons of CO2 annually compared to fossil fuels.',
                  future:
                      'Essential for achieving net-zero carbon targets by 2050.',
                ),
                CleanEnergyCard(
                  aspect: 'Energy Security',
                  contribution:
                      'Reliable baseload power generation for 24/7 electricity supply.',
                  impact: 'Reduces dependence on imported fossil fuels.',
                  future:
                      'Critical for energy independence and grid stability.',
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Healthcare Benefits',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            GridView(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1.95,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                BenefitStatCard(
                  value: '40+ million',
                  description: 'Nuclear medicine procedures annually worldwide',
                ),
                BenefitStatCard(
                  value: '95%',
                  description: 'Of hospitals use nuclear sterilized equipment',
                ),
                BenefitStatCard(
                  value: '30+ types',
                  description: 'Of medical radioisotopes in clinical use',
                ),
                BenefitStatCard(
                  value: '85%',
                  description: 'Cancer detection accuracy with PET scans',
                ),
              ],
            ),
            const SizedBox(height: 10),
            const HealthcareApplicationCard(
              icon: Icons.favorite_rounded,
              title: 'Cancer Treatment',
              description:
                  'Radioisotopes for targeted cancer therapy and tumor destruction.',
              benefits: [
                'Precise tumor targeting',
                'Minimal damage to healthy tissue',
                'Effective for various cancer types',
                'Non-invasive treatment options',
              ],
              examples: [
                'Iodine-131 for thyroid cancer',
                'Yttrium-90 for liver tumors',
                'Lutetium-177 for neuroendocrine tumors',
              ],
            ),
            const SizedBox(height: 10),
            const HealthcareApplicationCard(
              icon: Icons.psychology_rounded,
              title: 'Medical Imaging',
              description:
                  'Advanced diagnostic imaging using nuclear medicine techniques.',
              benefits: [
                'Early disease detection',
                'Real-time organ function monitoring',
                'Non-invasive diagnostics',
                'Precise anatomical visualization',
              ],
              examples: [
                'PET scans for cancer detection',
                'SPECT for heart imaging',
                'Bone scans for fractures',
              ],
            ),
            const SizedBox(height: 10),
            const HealthcareApplicationCard(
              icon: Icons.eco_rounded,
              title: 'Sterilization',
              description:
                  'Gamma radiation for medical equipment and pharmaceutical sterilization.',
              benefits: [
                'Complete pathogen elimination',
                'No chemical residues',
                'Penetrates packaging',
                'Cost-effective process',
              ],
              examples: [
                'Surgical instruments',
                'Syringes and catheters',
                'Pharmaceuticals',
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Healthcare Transformation',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            const HealthcareImpactRow(
              area: 'Rural Healthcare Access',
              current: 'Limited medical imaging facilities in remote areas',
              solution: 'Mobile nuclear medicine units for rural communities',
              impact: 'Improved early disease detection and treatment access',
              timeline: 'Short-term (2-3 years)',
            ),
            const SizedBox(height: 8),
            const HealthcareImpactRow(
              area: 'Cancer Treatment',
              current: 'Limited radiotherapy facilities nationally',
              solution:
                  'Regional nuclear medicine centers with radioisotope therapy',
              impact: 'Reduced medical tourism, improved survival rates',
              timeline: 'Medium-term (5-7 years)',
            ),
            const SizedBox(height: 8),
            const HealthcareImpactRow(
              area: 'Medical Training',
              current: 'Limited nuclear medicine expertise',
              solution:
                  'Partnership with uranium industry for medical isotope training',
              impact: 'Skilled healthcare workforce development',
              timeline: 'Long-term (7-10 years)',
            ),
            const SizedBox(height: 8),
            const HealthcareImpactRow(
              area: 'Research Capabilities',
              current: 'Basic medical research infrastructure',
              solution: 'Nuclear medicine research centers',
              impact: 'Local medical research advancement and innovation',
              timeline: 'Long-term (8-12 years)',
            ),
            const SizedBox(height: 20),
            const Text(
              '80 Years of Nuclear Family',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            const AnniversaryMilestoneCard(
              year: 1945,
              title: 'Birth of the Nuclear Age',
              country: 'United States',
              description:
                  'The first nuclear chain reaction and the dawn of nuclear technology.',
              significance:
                  'Marked the beginning of peaceful nuclear applications.',
              keyFigures: ['Enrico Fermi', 'Leo Szilard', 'Eugene Wigner'],
              achievements: [
                'First controlled nuclear chain reaction',
                'Foundation of nuclear physics',
                'Beginning of nuclear medicine',
              ],
              impactAreas: ['Energy', 'Medicine', 'Research', 'Technology'],
            ),
            const SizedBox(height: 10),
            const AnniversaryMilestoneCard(
              year: 1954,
              title: 'Atoms for Peace',
              country: 'Global Initiative',
              description:
                  'President Eisenhower\'s Atoms for Peace program launched.',
              significance:
                  'International cooperation for peaceful nuclear applications.',
              keyFigures: ['Dwight D. Eisenhower', 'Lewis Strauss'],
              achievements: [
                'International Atomic Energy Agency formation',
                'Nuclear technology sharing',
                'Peaceful nuclear cooperation',
              ],
              impactAreas: [
                'International Relations',
                'Technology Transfer',
                'Medical Applications',
              ],
            ),
            const SizedBox(height: 10),
            const AnniversaryMilestoneCard(
              year: 2025,
              title: '80 Years of Nuclear Family',
              country: 'Global',
              description:
                  'Celebrating 80 years of nuclear technology development and peaceful applications.',
              significance:
                  'Recognizing nuclear energy\'s role in clean energy transition.',
              keyFigures: [
                'Modern Nuclear Scientists',
                'IAEA Leadership',
                'Nuclear Industry Leaders',
              ],
              achievements: [
                '440+ nuclear reactors worldwide',
                'Clean energy contribution',
                'Medical isotope production',
                'Space exploration',
              ],
              impactAreas: [
                'Climate Change Mitigation',
                'Medical Advances',
                'Space Technology',
                'Energy Security',
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Research Hub - FPU & Energy Studies',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            const Text(
              'Access peer-reviewed research papers on Floating Power Units, renewable energy, and related technologies from leading institutions worldwide.',
              style: TextStyle(color: PortalColors.textSoft, height: 1.45),
            ),
            const SizedBox(height: 12),
            _ResearchHubSection(),
            const SizedBox(height: 20),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: PortalGradients.brand,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Building Namibia\'s Nuclear Medicine Future',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'By leveraging its uranium resources, Namibia can develop world-class nuclear medicine capabilities, improving healthcare outcomes while creating a sustainable medical isotope supply chain.',
                      style: TextStyle(
                        color: Colors.white,
                        height: 1.45,
                      ),
                    ),
                    SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _PortalCalloutStat(
                            label: 'Training Programs',
                            value: 'Specialists and technicians'),
                        _PortalCalloutStat(
                            label: 'Infrastructure',
                            value: 'Modern facilities nationwide'),
                        _PortalCalloutStat(
                            label: 'Innovation',
                            value: 'Medical isotope production'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            const PortalStatusNotice(
              text:
                  'Education is now a dedicated native parity page. Next iteration can add video embeds, course navigation, and downloadable learning packs.',
            ),
            const SizedBox(height: 12),
            if (onNavigateByTitle != null)
              ElevatedButton.icon(
                onPressed: () => onNavigateByTitle?.call('Mining'),
                icon: const Icon(Icons.arrow_forward_rounded),
                label: const Text('Learn More About Mining'),
              ),
          ],
        ),
      ),
    );
  }
}

class _PortalCalloutStat extends StatelessWidget {
  const _PortalCalloutStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 120),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFEAF4F2),
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12.6,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _ResearchHubSection extends StatefulWidget {
  const _ResearchHubSection();

  @override
  State<_ResearchHubSection> createState() => _ResearchHubSectionState();
}

class _ResearchHubSectionState extends State<_ResearchHubSection> {
  String selectedCategory = 'floating-power';

  final researchPapers = const {
    'floating-power': [
      _ResearchPaper(
        title: 'Floating Solar Photovoltaic System Design & Deployment',
        authors: 'International Renewable Energy Agency (IRENA)',
        institution: 'IRENA Technology Collaboration Programme',
        year: 2024,
        abstract: 'Comprehensive guide on floating solar design including hydrodynamic stability, mooring systems, and environmental impacts.',
        downloadUrl: 'https://irena.org/publications/floating-solar',
      ),
      _ResearchPaper(
        title: 'Offshore Floating Wind Turbines: Technology Review & Future Prospects',
        authors: 'García et al.',
        institution: 'International Energy Agency (IEA)',
        year: 2024,
        abstract: 'State-of-the-art review of floating offshore wind technology including substructures, installation, and maintenance.',
        downloadUrl: 'https://iea.org/reports/offshore-wind',
      ),
      _ResearchPaper(
        title: 'Environmental and Ecological Impacts of Floating Power Systems in Inland Waters',
        authors: 'Smith, Johnson & Lee',
        institution: 'UNESCO Institute for Water Education',
        year: 2023,
        abstract: 'Assessment of ecological effects on aquatic ecosystems, fisheries, and biodiversity from floating array deployment.',
        downloadUrl: 'https://unesco-ihe.org/floating-water',
      ),
    ],
    'renewable-energy': [
      _ResearchPaper(
        title: 'Integration of Variable Renewable Energy into Grids: Best Practices',
        authors: 'Global Wind Energy Council (GWEC)',
        institution: 'GWEC',
        year: 2024,
        abstract: 'Technical and operational guidance for integrating solar, wind, and hybrid systems into electrical grids.',
        downloadUrl: 'https://gwec.net/grid-integration',
      ),
      _ResearchPaper(
        title: 'Energy Storage Technologies for Grid Stabilization & Load Shifting',
        authors: 'Dunn et al.',
        institution: 'National Renewable Energy Laboratory (NREL)',
        year: 2023,
        abstract: 'Review of battery storage, pumped hydro, and emerging technologies for renewable energy buffering.',
        downloadUrl: 'https://nrel.gov/energy-storage',
      ),
      _ResearchPaper(
        title: 'Environmental Compliance and Monitoring Standards for Renewable Projects',
        authors: 'United Nations Environment Programme',
        institution: 'UNEP',
        year: 2023,
        abstract: 'Standardized environmental monitoring frameworks and compliance reporting for renewable energy installations.',
        downloadUrl: 'https://unep.org/renewable-monitoring',
      ),
    ],
    'namibia-energy': [
      _ResearchPaper(
        title: 'Namibia Energy Strategy 2030: Pathways to 100% Renewable Electricity',
        authors: 'Ministry of Mines and Energy',
        institution: 'Ministry of Mines and Energy, Namibia',
        year: 2024,
        abstract: 'National roadmap for renewable energy transition with specific targets for floating, solar, and wind deployment.',
        downloadUrl: 'https://mme.gov.na/energy-strategy-2030',
      ),
      _ResearchPaper(
        title: 'Namibia\'s Water and Energy Nexus: Floating Solar Potential in Dams',
        authors: 'Simons & Kapipi',
        institution: 'University of Namibia (UNAM)',
        year: 2023,
        abstract: 'Analysis of Namibia\'s major dam systems for floating solar deployment with hydrology and evaporation considerations.',
        downloadUrl: 'https://unam.na/research/floating-solar',
      ),
      _ResearchPaper(
        title: 'Namibian Coastal Wind Resource Assessment & Grid Connection Study',
        authors: 'GIZ & Ministry of Mines and Energy',
        institution: 'Deutsche Gesellschaft für Internationale Zusammenarbeit (GIZ)',
        year: 2023,
        abstract: 'Wind resource mapping of Namibian coastal zones with transmission infrastructure recommendations.',
        downloadUrl: 'https://giz.de/namibia-wind',
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final selectedPapers = researchPapers[selectedCategory] ?? [];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Filter by Topic',
                      style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                    ),
                    Icon(Icons.filter_list_rounded, size: 18, color: PortalColors.brandPrimary),
                  ],
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _CategoryChip(
                        label: 'Floating Power',
                        isSelected: selectedCategory == 'floating-power',
                        onTap: () => setState(() => selectedCategory = 'floating-power'),
                      ),
                      const SizedBox(width: 8),
                      _CategoryChip(
                        label: 'Renewable Energy',
                        isSelected: selectedCategory == 'renewable-energy',
                        onTap: () => setState(() => selectedCategory = 'renewable-energy'),
                      ),
                      const SizedBox(width: 8),
                      _CategoryChip(
                        label: 'Namibia Energy',
                        isSelected: selectedCategory == 'namibia-energy',
                        onTap: () => setState(() => selectedCategory = 'namibia-energy'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          if (selectedPapers.isEmpty)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text('No papers available in this category.'),
            )
          else
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < selectedPapers.length; i++) ...[
                    if (i > 0) const Padding(padding: EdgeInsets.only(top: 12), child: Divider()),
                    if (i > 0) const SizedBox(height: 12),
                    _ResearchPaperCard(paper: selectedPapers[i]),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(),
      backgroundColor: const Color(0xFFF8FAF8),
      selectedColor: PortalColors.brandPrimary.withValues(alpha: 0.2),
      side: BorderSide(
        color: isSelected ? PortalColors.brandPrimary : const Color(0x1A0A6C63),
      ),
      labelStyle: TextStyle(
        fontWeight: FontWeight.w700,
        color: isSelected ? PortalColors.brandPrimary : PortalColors.textSoft,
        fontSize: 12,
      ),
    );
  }
}

class _ResearchPaperCard extends StatelessWidget {
  const _ResearchPaperCard({required this.paper});

  final _ResearchPaper paper;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAF8),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            paper.title,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(Icons.person_rounded, size: 14, color: PortalColors.textSoft),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  paper.authors,
                  style: const TextStyle(fontSize: 11, color: PortalColors.textSoft),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.business_rounded, size: 14, color: PortalColors.textSoft),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  '${paper.institution} (${paper.year})',
                  style: const TextStyle(fontSize: 11, color: PortalColors.textSoft),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            paper.abstract,
            style: const TextStyle(fontSize: 12, color: PortalColors.textSoft, height: 1.4),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: () async {
              if (await canLaunchUrl(Uri.parse(paper.downloadUrl))) {
                await launchUrl(Uri.parse(paper.downloadUrl), mode: LaunchMode.externalApplication);
              }
            },
            icon: const Icon(Icons.download_rounded, size: 16),
            label: const Text('Download Paper'),
          ),
        ],
      ),
    );
  }
}

class _ResearchPaper {
  const _ResearchPaper({
    required this.title,
    required this.authors,
    required this.institution,
    required this.year,
    required this.abstract,
    required this.downloadUrl,
  });

  final String title;
  final String authors;
  final String institution;
  final int year;
  final String abstract;
  final String downloadUrl;
}
