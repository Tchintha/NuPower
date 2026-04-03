import 'package:flutter/material.dart';
import '../backend/fpu_simulation_service.dart';
import '../ui/fpu_components.dart';
import '../ui/portal_design.dart';

class FPUDeploymentPage extends StatefulWidget {
  const FPUDeploymentPage({super.key});

  @override
  State<FPUDeploymentPage> createState() => _FPUDeploymentPageState();
}

class _FPUDeploymentPageState extends State<FPUDeploymentPage> {
  // Input parameters
  FPULocation _selectedLocation = FPUSimulationService.namibiaCoastalLocations[0];
  ReactorType _selectedReactorType = ReactorType.smr;
  int _numFPUs = 1;
  int _year = 2026;
  double _coastalSensitivity = 0.5;
  int _energyDemand = 500;

  // Simulation result
  FPUSimulationResult? _result;
  bool _isSimulating = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: PortalGradients.pageBackground),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            // Hero Section
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: PortalGradients.brand,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FPU Deployment Simulator',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Decision-support engine for Floating Nuclear Power Units deployment analysis along Namibia\'s coastline.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.92),
                          height: 1.45,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Configuration Section
            const _SectionTitle(title: 'Configure Deployment'),
            const SizedBox(height: 12),

            // Location Selection
            Text(
              'Coastal Location',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(10),
              ),
              child: DropdownButton<FPULocation>(
                value: _selectedLocation,
                isExpanded: true,
                underline: const SizedBox(),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                items: FPUSimulationService.namibiaCoastalLocations
                    .map((loc) => DropdownMenuItem(
                          value: loc,
                          child: Text(loc.name),
                        ))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedLocation = value);
                  }
                },
              ),
            ),
            const SizedBox(height: 14),

            // Reactor Type Selection
            Text(
              'Reactor Type',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: FPUReactorTypeCard(
                    reactorType: ReactorType.smr,
                    isSelected: _selectedReactorType == ReactorType.smr,
                    onTap: () => setState(() => _selectedReactorType = ReactorType.smr),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FPUReactorTypeCard(
                    reactorType: ReactorType.floatingNpp,
                    isSelected: _selectedReactorType == ReactorType.floatingNpp,
                    onTap: () => setState(() => _selectedReactorType = ReactorType.floatingNpp),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Number of FPUs
            _SliderCard(
              label: 'Number of FPUs',
              value: _numFPUs.toDouble(),
              min: 1,
              max: 5,
              divisions: 4,
              onChanged: (value) => setState(() => _numFPUs = value.toInt()),
              valueLabel: '${_numFPUs} unit${_numFPUs == 1 ? '' : 's'}',
            ),
            const SizedBox(height: 12),

            // Year
            _SliderCard(
              label: 'Target Year',
              value: _year.toDouble(),
              min: 2026,
              max: 2040,
              divisions: 14,
              onChanged: (value) => setState(() => _year = value.toInt()),
              valueLabel: '$_year',
            ),
            const SizedBox(height: 12),

            // Coastal Sensitivity
            _SliderCard(
              label: 'Coastal Sensitivity',
              value: _coastalSensitivity,
              min: 0,
              max: 1,
              divisions: 10,
              onChanged: (value) => setState(() => _coastalSensitivity = value),
              valueLabel: '${(_coastalSensitivity * 100).toStringAsFixed(0)}%',
            ),
            const SizedBox(height: 12),

            // Energy Demand
            _SliderCard(
              label: 'Energy Demand (MW)',
              value: _energyDemand.toDouble(),
              min: 100,
              max: 2000,
              divisions: 19,
              onChanged: (value) => setState(() => _energyDemand = value.toInt()),
              valueLabel: '${_energyDemand} MW',
            ),
            const SizedBox(height: 20),

            // Simulate Button
            ElevatedButton(
              onPressed: _isSimulating ? null : _runSimulation,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                backgroundColor: const Color(0xFF0A6C63),
                disabledBackgroundColor: Colors.grey[400],
              ),
              child: _isSimulating
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        strokeWidth: 2.5,
                      ),
                    )
                  : Text(
                      'Run Simulation',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
            ),
            const SizedBox(height: 24),

            // Results Section
            if (_result != null) ...[
              const _SectionTitle(title: 'Simulation Results'),
              const SizedBox(height: 12),

              // Recommendation Card
              FPURecommendationCard(
                recommendation: _result!.recommendation,
              ),
              const SizedBox(height: 16),

              // Geological Risk
              GeologicalRiskCard(geo: _result!.geo),
              const SizedBox(height: 16),

              // Energy Production
              EnergyProductionCard(energy: _result!.energy),
              const SizedBox(height: 16),

              // Economic Impact
              EconomicImpactCard(economy: _result!.economy),
              const SizedBox(height: 16),

              // Environmental Impact
              EnvironmentalImpactCard(environment: _result!.environment),
              const SizedBox(height: 16),

              // Future Insights
              _FutureInsightsCard(future: _result!.future),
              const SizedBox(height: 16),

              // Export Result Button
              OutlinedButton.icon(
                onPressed: () => _shareResults(_result!),
                icon: const Icon(Icons.share_rounded),
                label: const Text('Share Results'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _runSimulation() {
    setState(() => _isSimulating = true);

    // Simulate network delay for more realistic UX
    Future.delayed(const Duration(milliseconds: 800), () {
      final input = FPUSimulationInput(
        location: _selectedLocation,
        numFPUs: _numFPUs,
        reactorType: _selectedReactorType,
        year: _year,
        coastalSensitivity: _coastalSensitivity,
        energyDemand: _energyDemand,
      );

      final result = FPUSimulationService.simulate(input);

      setState(() {
        _result = result;
        _isSimulating = false;
      });

      // Scroll to results
      Future.delayed(const Duration(milliseconds: 100), () {
        _scrollToResults();
      });
    });
  }

  void _scrollToResults() {
    // This would scroll to the results section if using a ScrollController
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Simulation complete! See results below.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _shareResults(FPUSimulationResult result) {
    final json = result.toJson();
    final summary = '''
FPU Deployment Simulation Results

Location: ${_selectedLocation.name}
Configuration: ${_numFPUs} × ${_selectedReactorType == ReactorType.smr ? 'SMR (70 MW)' : 'Floating NPP (500 MW)'}
Year: $_year

RECOMMENDATION: ${result.recommendation.recommendation}
Overall Score: ${result.recommendation.overallScore.toStringAsFixed(0)}/100

Energy: ${result.energy.totalEnergyProduced} MW (${result.energy.percentageOfDemandCovered.toStringAsFixed(0)}% of demand)
Jobs: ${result.economy.jobsCreated}
Investment: \$${result.economy.estimatedInvestment}M

Geological Risk: ${result.geo.riskLevel}
Environmental Impact: ${result.environment.impactLevel}

${result.recommendation.reasoning}
''';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Results summary copied! (In full app, would share to clipboard/social)'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Close',
          onPressed: () {},
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
    );
  }
}

class _SliderCard extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;
  final String valueLabel;

  const _SliderCard({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
    required this.valueLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF0A6C63).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                child: Text(
                  valueLabel,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0A6C63),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
            activeColor: const Color(0xFF0A6C63),
            inactiveColor: Colors.grey[300],
          ),
        ],
      ),
    );
  }
}

class _FutureInsightsCard extends StatelessWidget {
  final FutureInsights future;

  const _FutureInsightsCard({required this.future});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: const Border(
          left: BorderSide(color: Colors.purple, width: 4),
        ),
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.travel_explore_rounded, color: Colors.purple, size: 24),
              const SizedBox(width: 10),
              Text(
                'Future Insights (2040)',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Text(
                      '${future.projectedEnergyDemand2040}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple,
                      ),
                    ),
                    const Text(
                      'Projected Demand',
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      '${(future.adjustedRiskScore2040 * 100).toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple,
                      ),
                    ),
                    const Text(
                      'Adjusted Risk',
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            future.trendAnalysis,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 10),
          Text(
            'Recommendations',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          ...future.recommendations.take(3).map((rec) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                const Icon(Icons.check, size: 18, color: Colors.purple),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    rec,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
