import 'package:flutter/material.dart';
import '../ui/portal_components.dart';
import '../ui/portal_design.dart';
import '../ui/portal_safety_components.dart';

class SafetyDetailsPage extends StatelessWidget {
  const SafetyDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth >= 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Safety & Protocols'),
        backgroundColor: Colors.white,
        foregroundColor: PortalColors.brandPrimary,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: PortalGradients.pageBackground),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            const Text(
              'General Safety Overview',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isWide ? 4 : 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: isWide ? 1.5 : 1.05,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                SafetyMetricCard(
                  icon: Icons.shield_rounded,
                  title: 'Zero Fatalities',
                  value: '1,247 days',
                  description: 'Continuous operation without fatalities.',
                  status: 'excellent',
                ),
                SafetyMetricCard(
                  icon: Icons.construction_rounded,
                  title: 'Lost Time Injury',
                  value: '0.12',
                  description: 'Per 200,000 work hours (top shelf).',
                  status: 'excellent',
                ),
                SafetyMetricCard(
                  icon: Icons.monitor_heart_rounded,
                  title: 'Training Hours',
                  value: '125,000+',
                  description: 'Annual safety training sessions.',
                  status: 'good',
                ),
                SafetyMetricCard(
                  icon: Icons.visibility_rounded,
                  title: 'Radiation',
                  value: '<1 mSv/yr',
                  description: 'Average worker exposure level.',
                  status: 'excellent',
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Safety Protocols',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.amber[50]!, Colors.orange[50]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange[300]!, width: 1.5),
              ),
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_rounded, color: Colors.orange[700], size: 24),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'FPU Deployment Analysis',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.orange[900],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Floating Nuclear Power Units undergo rigorous geological safety assessment before deployment.',
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const SafetyProtocolCard(
              icon: Icons.bolt_rounded,
              category: 'Radiation Safety',
              measures: [
                'ALARA principle implementation',
                'Continuous air monitoring',
                'Personal dosimetry badges',
              ],
            ),
            const SizedBox(height: 10),
            const SafetyProtocolCard(
              icon: Icons.favorite_rounded,
              category: 'Health',
              measures: [
                'Medical screening',
                'Annual assessments',
                'Mental health programs',
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Regulatory Compliance',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            const ComplianceStandardCard(
              standard: 'IAEA Safety',
              description: 'International requirements for mining safety.',
              status: 'Compliant',
            ),
            const SizedBox(height: 8),
            const ComplianceStandardCard(
              standard: 'Namibian Atomic Act',
              description: 'National legislation for radiation safety.',
              status: 'Compliant',
            ),
            const SizedBox(height: 24),
            const Text(
              'Sustainability Metrics',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isWide ? 4 : (screenWidth < 400 ? 1 : 2),
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: isWide ? 1.2 : 1.05,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                SustainabilityMetricCard(
                  icon: Icons.energy_savings_leaf_rounded,
                  title: 'Carbon',
                  value: '2.1 kg',
                  description: 'CO2 footprint per kg produced.',
                ),
                SustainabilityMetricCard(
                  icon: Icons.water_rounded,
                  title: 'Water',
                  value: '95%',
                  description: 'Water recycling efficiency rate.',
                ),
                SustainabilityMetricCard(
                  icon: Icons.recycling_rounded,
                  title: 'Rehab',
                  value: '87%',
                  description: 'Mined areas rehabilitated.',
                ),
                SustainabilityMetricCard(
                  icon: Icons.wb_sunny_rounded,
                  title: 'Renewable',
                  value: '32%',
                  description: 'Operational energy from solar/wind.',
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Impact Comparison',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            DecoratedBox(
              decoration: const BoxDecoration(
                gradient: PortalGradients.quickFacts,
                borderRadius: BorderRadius.all(Radius.circular(16)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: GridView(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isWide ? 4 : 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: isWide ? 1.6 : 1.2,
                  ),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    EnergyImpactCard(
                      source: 'Uranium',
                      metric: '0.02 deaths',
                      note: 'Safest large-scale source',
                      color: Color(0xFF0A6C63),
                    ),
                    EnergyImpactCard(
                      source: 'Solar',
                      metric: '0.44 deaths',
                      note: 'Safe renewable profile',
                      color: Color(0xFF1E78D2),
                    ),
                    EnergyImpactCard(
                      source: 'Oil',
                      metric: '18.4 deaths',
                      note: 'High health burden',
                      color: Color(0xFFCE7B1A),
                    ),
                    EnergyImpactCard(
                      source: 'Coal',
                      metric: '24.6 deaths',
                      note: 'Highest intensity',
                      color: Color(0xFFB54545),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            const PortalStatusNotice(
              text: 'Protocol data is updated quarterly based on compliance audits.',
            ),
          ],
        ),
      ),
    );
  }
}
