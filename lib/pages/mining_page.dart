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
              title: 'Mining Operations',
              description:
                  'Explore Namibia\'s uranium mining operations from strategic locations to extraction methods, processing flow, and remote technology integration.',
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
                      label: 'Extraction Methods',
                      accentColor: PortalColors.brandPrimary,
                    ),
                    AnimatedMetricCard(
                      value: '24/7',
                      label: 'Remote Operations',
                      accentColor: const Color(0xFF196FB5),
                    ),
                    AnimatedMetricCard(
                      value: '3+',
                      label: 'Mine Complexes',
                      accentColor: const Color(0xFF7A4A24),
                    ),
                    AnimatedMetricCard(
                      value: 'High',
                      label: 'Safety Compliance',
                      accentColor: PortalColors.success,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Uranium Mining Methods',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            const MiningMethodCard(
              title: 'Open Pit Mining',
              icon: Icons.landscape_rounded,
              description:
                  'Large-scale surface excavation for shallow deposits with high throughput and strong ore recovery.',
              bestFor:
                  'Large, shallow ore bodies with low-to-medium uranium grades',
              gradeRange: '0.05% - 0.2% U3O8',
              advantages: [
                'High production rates and efficient bulk extraction',
                'Lower operating cost per ton compared with underground mining',
                'Straightforward equipment maintenance and logistics',
              ],
              challenges: [
                'Large surface footprint and landscape disturbance',
                'Dust, water management, and rehabilitation complexity',
              ],
            ),
            const SizedBox(height: 10),
            const MiningMethodCard(
              title: 'In-Situ Leaching (ISL)',
              icon: Icons.water_drop_rounded,
              description:
                  'Chemical solutions dissolve uranium in place and recovery wells bring solution to surface processing.',
              bestFor:
                  'Permeable sandstone-hosted deposits and confined aquifer systems',
              gradeRange: '0.03% - 0.15% U3O8',
              advantages: [
                'Minimal surface disturbance and smaller infrastructure needs',
                'Lower worker exposure in active extraction zones',
                'Faster startup than many conventional mine builds',
              ],
              challenges: [
                'Groundwater monitoring and restoration requirements',
                'Only viable in specific hydrogeological settings',
              ],
            ),
            const SizedBox(height: 10),
            const MiningMethodCard(
              title: 'Underground Mining',
              icon: Icons.engineering_rounded,
              description:
                  'Subsurface extraction using shafts and tunnels to access deeper, high-grade deposits.',
              bestFor:
                  'Deep ore bodies and structurally controlled high-grade mineralization',
              gradeRange: '0.2% - 20% U3O8',
              advantages: [
                'Lower surface disturbance relative to open pit operations',
                'Access to high-grade deep resources',
                'Selective extraction improves ore control',
              ],
              challenges: [
                'Higher operating cost and stricter ventilation demands',
                'Greater technical and safety complexity underground',
              ],
            ),
            const SizedBox(height: 10),
            const MiningMethodCard(
              title: 'Heap Leaching',
              icon: Icons.factory_rounded,
              description:
                  'Crushed ore is stacked on lined pads and irrigated with leach solutions to recover uranium.',
              bestFor:
                  'Lower-grade and oxidized ore streams, including stockpiles',
              gradeRange: '0.01% - 0.08% U3O8',
              advantages: [
                'Lower processing cost for marginal ore economics',
                'Flexible scale and reduced plant complexity',
              ],
              challenges: [
                'Lower recovery rates and weather dependence',
                'Long-cycle solution management and containment controls',
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Uranium Occurrences',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            const UraniumOccurrenceCard(
              title: 'Sandstone-Hosted Deposits',
              subtitle:
                  'Uranium concentrated in permeable sandstone via groundwater movement and redox fronts.',
              extraction: 'Primarily ISL, with selective conventional mining',
              grade: '0.05% - 0.2% U3O8',
              locations: ['Namibia', 'Kazakhstan', 'Wyoming', 'Niger'],
            ),
            const SizedBox(height: 10),
            const UraniumOccurrenceCard(
              title: 'Aqueous Uranium Sources',
              subtitle:
                  'Uranium dissolved in groundwater, process waters, and seawater requiring concentration steps.',
              extraction: 'Ion exchange, adsorption, and membrane filtration',
              grade: 'ppm-level to 100+ ppm',
              locations: ['Groundwater systems', 'Process waters', 'Seawater'],
            ),
            const SizedBox(height: 10),
            const UraniumOccurrenceCard(
              title: 'Unconformity-Related Deposits',
              subtitle:
                  'High-grade uranium associated with major geological boundaries and structural controls.',
              extraction: 'Underground mining with intensive ore handling',
              grade: '1% - 20% U3O8',
              locations: ['Canada', 'Australia'],
            ),
            const SizedBox(height: 20),
            const Text(
              'Mine-to-Concentrate Process',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            const MiningProcessStepCard(
              index: 1,
              title: 'Exploration and Resource Modeling',
              description:
                  'Geological mapping, drilling, and orebody modeling define mine plans and economic boundaries.',
            ),
            const MiningProcessStepCard(
              index: 2,
              title: 'Extraction',
              description:
                  'Ore is mined by open pit, ISL, underground, or hybrid approaches based on depth and geology.',
            ),
            const MiningProcessStepCard(
              index: 3,
              title: 'Ore Preparation and Leaching',
              description:
                  'Crushing and chemical leaching mobilize uranium for recovery and concentration.',
            ),
            const MiningProcessStepCard(
              index: 4,
              title: 'Recovery and Concentration',
              description:
                  'Ion exchange/solvent extraction and precipitation produce uranium concentrate (yellowcake).',
            ),
            const MiningProcessStepCard(
              index: 5,
              title: 'Tailings and Environmental Management',
              description:
                  'Tailings systems, water treatment, and rehabilitation plans protect workers, communities, and ecosystems.',
            ),
            const SizedBox(height: 6),
            const PortalStatusNotice(
              text:
                  'Mining is now a dedicated native parity page. Next iteration can add interactive mine map layers, method comparison charts, and downloadable field reports.',
            ),
          ],
        ),
      ),
    );
  }
}
