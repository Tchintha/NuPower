import 'package:flutter/material.dart';

import '../ui/portal_components.dart';
import '../ui/portal_design.dart';
import '../ui/portal_mining_components.dart';

class MiningPage extends StatelessWidget {
  const MiningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: PortalGradients.pageBackground),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            const PortalSectionHeroCard(
              title: 'Floating Power Plants',
              description:
                  'Explore floating energy technologies, where they are already deployed, and how Namibia can use floating nuclear and hybrid systems for reliable power.',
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
                    childAspectRatio: 1.45,
                  ),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    AnimatedMetricCard(
                      value: '4',
                      label: 'Technology Pathways',
                      accentColor: PortalColors.brandPrimary,
                    ),
                    AnimatedMetricCard(
                      value: '3',
                      label: 'Priority Namibian Sites',
                      accentColor: const Color(0xFF196FB5),
                    ),
                    AnimatedMetricCard(
                      value: '2-7 yrs',
                      label: 'Rollout Horizon',
                      accentColor: const Color(0xFF7A4A24),
                    ),
                    AnimatedMetricCard(
                      value: '5',
                      label: 'Safety Pillars',
                      accentColor: PortalColors.success,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Concept Images',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                'assets/images/floating-solar-concept.jpg',
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                'assets/images/floating-wind-concept.jpg',
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                'assets/images/floating-nuclear-concept.jpg',
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Floating Power Technology Types',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            const MiningMethodCard(
              title: 'Floating Solar (FPV)',
              icon: Icons.solar_power_rounded,
              description:
                  'Solar panels are mounted on floating structures placed on dams and reservoirs.',
              bestFor:
                  'High-sun inland water bodies where land conservation and evaporation control are priorities',
              gradeRange: 'Commercial and mature',
              advantages: [
                'Improves panel efficiency due to cooling from water',
                'Reduces evaporation losses in drought-prone regions',
                'Scalable by adding modular floating arrays',
              ],
              challenges: [
                'Needs reservoir suitability and anchoring design',
                'Requires cleaning and maintenance logistics on water',
              ],
            ),
            const SizedBox(height: 10),
            const MiningMethodCard(
              title: 'Floating Wind',
              icon: Icons.air_rounded,
              description:
                  'Wind turbines mounted on floating platforms anchored offshore in deeper waters.',
              bestFor:
                  'Coastlines with stronger offshore wind regimes where fixed-bottom turbines are limited',
              gradeRange: 'Early commercial scale',
              advantages: [
                'Access to higher and more stable offshore wind speeds',
                'Minimal land use footprint onshore',
                'Can support long-term clean power and hydrogen pathways',
              ],
              challenges: [
                'High capital costs and marine engineering complexity',
                'Grid interconnection and port support are critical',
              ],
            ),
            const SizedBox(height: 10),
            const MiningMethodCard(
              title: 'Floating Gas / Thermal Powerships',
              icon: Icons.local_fire_department_rounded,
              description:
                  'Barge or ship-based generation units connected to the grid through coastal infrastructure.',
              bestFor:
                  'Short-to-medium term power stability during supply gaps and peak demand periods',
              gradeRange: 'Widely deployed transitional option',
              advantages: [
                'Fast deployment compared with large onshore plants',
                'Dispatchable power for baseload and balancing',
                'Can be positioned near major load centers via ports',
              ],
              challenges: [
                'Fuel price exposure and emissions profile',
                'Contract and tariff structure must be carefully designed',
              ],
            ),
            const SizedBox(height: 10),
            const MiningMethodCard(
              title: 'Floating Nuclear Power Units (FNPP / SMR-based)',
              icon: Icons.energy_savings_leaf_rounded,
              description:
                  'Reactor systems on marine platforms designed for reliable low-carbon power near coastal demand centers.',
              bestFor:
                  'Countries needing stable non-fossil baseload and phased deployment close to ports',
              gradeRange: 'Deployed in limited cases; expanding globally',
              advantages: [
                'High reliability with low operational carbon emissions',
                'Modular expansion path from smaller to larger capacity',
                'Supports desalination, industrial heat, and grid stability',
              ],
              challenges: [
                'Requires strong nuclear regulation and emergency readiness',
                'Needs clear financing, waste strategy, and public trust',
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Where Floating Plants Are Implemented',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            const UraniumOccurrenceCard(
              title: 'Asia: Reservoir and Coastal Scale-Up',
              subtitle:
                  'China and Singapore have demonstrated large floating solar deployments and rapid scale-up pathways.',
              extraction: 'Floating solar and integrated coastal energy',
              grade: 'Commercial and rapidly growing',
              locations: ['China', 'Singapore', 'Japan'],
            ),
            const SizedBox(height: 10),
            const UraniumOccurrenceCard(
              title: 'Europe: Floating Wind Leadership',
              subtitle:
                  'North Sea projects pioneered floating wind commercialization in deeper waters.',
              extraction: 'Floating offshore wind',
              grade: 'Early commercial operation',
              locations: ['United Kingdom', 'Norway', 'Portugal'],
            ),
            const SizedBox(height: 10),
            const UraniumOccurrenceCard(
              title: 'Africa: Fast-Track Powership Use',
              subtitle:
                  'Several countries have used floating thermal plants to close urgent supply gaps.',
              extraction: 'Floating gas and thermal generation',
              grade: 'Operational in multiple markets',
              locations: ['Ghana', 'Mozambique', 'South Africa'],
            ),
            const SizedBox(height: 20),
            const Text(
              'Namibia Deployment Path (Phased)',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            const MiningProcessStepCard(
              index: 1,
              title: 'Phase 1: Floating Solar on Dams',
              description:
                  'Start with Hardap and Naute-style dam opportunities to add fast renewable capacity while reducing evaporation losses.',
            ),
            const MiningProcessStepCard(
              index: 2,
              title: 'Phase 2: Coastal Grid and Port Readiness',
              description:
                  'Strengthen transmission corridors and port-side interconnection frameworks around Walvis Bay and nearby load centers.',
            ),
            const MiningProcessStepCard(
              index: 3,
              title: 'Phase 3: Transitional Dispatchable Capacity',
              description:
                  'Use temporary floating thermal support only where needed to stabilize supply while long-term clean assets come online.',
            ),
            const MiningProcessStepCard(
              index: 4,
              title: 'Phase 4: Floating Nuclear Feasibility Program',
              description:
                  'Run licensing, site screening, emergency planning, and financing studies for SMR/FNPP options at suitable coastal zones.',
            ),
            const MiningProcessStepCard(
              index: 5,
              title: 'Phase 5: Integrated Low-Carbon Coastal Hubs',
              description:
                  'Combine floating generation, storage, desalination, and industrial demand to build resilient energy-water systems.',
            ),
            const SizedBox(height: 20),
            const Text(
              'Safety and Governance Focus',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            const MiningProcessStepCard(
              index: 1,
              title: 'Nuclear Regulatory Readiness',
              description:
                  'Establish clear licensing pathways, independent oversight, and transparent compliance reporting before deployment decisions.',
            ),
            const MiningProcessStepCard(
              index: 2,
              title: 'Marine Environmental Monitoring',
              description:
                  'Track thermal effects, biodiversity indicators, and water quality continuously around floating assets and anchor zones.',
            ),
            const MiningProcessStepCard(
              index: 3,
              title: 'Emergency Preparedness and Security',
              description:
                  'Adopt layered emergency response plans, regular drills, cyber controls, and maritime security protocols.',
            ),
            const MiningProcessStepCard(
              index: 4,
              title: 'Community Engagement and Skills',
              description:
                  'Build public trust through open consultation, local workforce training, and partnerships with universities and technical colleges.',
            ),
            const SizedBox(height: 6),
            const PortalStatusNotice(
              text:
                  'This page now tracks floating power technologies and Namibia implementation pathways. Next iteration can add an interactive site suitability map and scenario comparison dashboard.',
            ),
          ],
        ),
      ),
    );
  }
}
