import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  FPULocation _selectedLocation =
      FPUSimulationService.namibiaCoastalLocations[0];
  ReactorType _selectedReactorType = ReactorType.smr;
  int _numFPUs = 1;
  int _year = 2026;
  double _coastalSensitivity = 0.5;
  int _energyDemand = 500;

  // AI simulation suite inputs
  NamibiaSiteProfile _selectedAiSite =
      FPUSimulationService.namibiaSiteProfiles[2];
  String _selectedForecastTechnology = 'Floating Solar';
  String _selectedSuitabilityTechnology = 'Floating Solar';
  double _solarRadiation = 6.0;
  double _windSpeed = 8.5;
  double _temperature = 18.0;
  double _panelEfficiency = 0.22;
  double _panelAreaM2 = 1400;
  double _turbineRatingKw = 6000;
  int _turbineCount = 2;
  double _capacityFactor = 0.42;
  double _waveHeight = 2.4;
  double _currentSpeed = 1.6;
  double _tidalRange = 1.2;
  double _seaStateIndex = 0.72;
  double _legalConstraintWeight = 0.52;
  double _environmentalSensitivity = 0.7;
  double _infrastructureWeight = 0.88;

  // Simulation result
  FPUSimulationResult? _result;
  bool _isSimulating = false;

  void _syncSelectedSite(NamibiaSiteProfile site) {
    setState(() {
      _selectedAiSite = site;
      _solarRadiation = site.solarIrradiance;
      _windSpeed = site.windSpeed;
      _temperature = site.temperature;
      _waveHeight = site.coastal
          ? (site.waveEnergyIndex * 4.2).clamp(0.8, 5.5).toDouble()
          : 0.0;
      _currentSpeed = site.coastal
          ? (site.currentStrengthIndex * 2.8).clamp(0.5, 3.5).toDouble()
          : 0.0;
      _tidalRange = site.coastal
          ? (0.8 + site.waveEnergyIndex * 1.8).clamp(0.5, 4.0).toDouble()
          : 0.0;
      _seaStateIndex = site.coastal
          ? (0.6 + site.waveEnergyIndex * 0.35).clamp(0.5, 1.0).toDouble()
          : 0.0;
      _legalConstraintWeight = site.legalConstraintIndex;
      _environmentalSensitivity = site.environmentalSensitivity;
      _infrastructureWeight = site.infrastructureIndex;
      if (site.waterBodyType.toLowerCase().contains('dam')) {
        _selectedForecastTechnology = 'Floating Solar';
        _selectedSuitabilityTechnology = 'Floating Solar';
      } else if (site.coastal) {
        _selectedForecastTechnology = 'Floating Wind';
        _selectedSuitabilityTechnology = 'Floating Wind';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final aiPowerForecast = FPUSimulationService.forecastPowerOutput(
      PowerForecastInput(
        site: _selectedAiSite,
        technology: _selectedForecastTechnology,
        solarRadiation: _solarRadiation,
        windSpeed: _windSpeed,
        temperature: _temperature,
        panelEfficiency: _panelEfficiency,
        panelAreaM2: _panelAreaM2,
        turbineRatingKw: _turbineRatingKw,
        turbineCount: _turbineCount,
        capacityFactor: _capacityFactor,
      ),
    );
    final oceanIntelligence = FPUSimulationService.analyzeOceanIntelligence(
      OceanIntelligenceInput(
        site: _selectedAiSite,
        waveHeight: _waveHeight,
        currentSpeed: _currentSpeed,
        tidalRange: _tidalRange,
        seaStateIndex: _seaStateIndex,
      ),
    );
    final siteSuitability = FPUSimulationService.evaluateSiteSuitability(
      SiteSuitabilityInput(
        site: _selectedAiSite,
        technology: _selectedSuitabilityTechnology,
        solarRadiation: _solarRadiation,
        windSpeed: _windSpeed,
        legalConstraintWeight: _legalConstraintWeight,
        environmentalSensitivity: _environmentalSensitivity,
        infrastructureWeight: _infrastructureWeight,
      ),
    );

    return Container(
      decoration: const BoxDecoration(gradient: PortalGradients.pageBackground),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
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
                    'AI Simulation Suite',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Predict power output, marine potential, and site viability using Namibia-specific locations, weather ranges, population context, and legal constraints.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.92),
                          height: 1.45,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const _SectionTitle(title: 'AI Simulation Suite'),
            const SizedBox(height: 10),
            _NamibiaSiteMapCard(
              sites: FPUSimulationService.namibiaSiteProfiles,
              selectedSite: _selectedAiSite,
              onSelected: _syncSelectedSite,
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0x1A0A6C63)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButtonFormField<NamibiaSiteProfile>(
                    initialValue: _selectedAiSite,
                    decoration: const InputDecoration(
                      labelText: 'Namibia site profile',
                      border: OutlineInputBorder(),
                    ),
                    items: FPUSimulationService.namibiaSiteProfiles
                        .map(
                          (site) => DropdownMenuItem<NamibiaSiteProfile>(
                            value: site,
                            child: Text(
                                '${site.name} • ${site.region} • pop. ${site.populationApprox}'),
                          ),
                        )
                        .toList(growable: false),
                    onChanged: (value) {
                      if (value != null) _syncSelectedSite(value);
                    },
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Selected site: ${_selectedAiSite.name} in ${_selectedAiSite.region} | ${_selectedAiSite.waterBodyType} | catchment population ${_selectedAiSite.populationApprox}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: PortalColors.brandPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'This profile seeds the weather, infrastructure, and legal inputs used by all AI simulations below.',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: PortalColors.textSoft),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const _SectionTitle(title: 'AI Power Output Forecaster'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0x1A0A6C63)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: _selectedForecastTechnology,
                    decoration: const InputDecoration(
                      labelText: 'Forecast technology',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                          value: 'Floating Solar',
                          child: Text('Floating Solar')),
                      DropdownMenuItem(
                          value: 'Floating Wind', child: Text('Floating Wind')),
                      DropdownMenuItem(
                          value: 'Hybrid', child: Text('Hybrid solar + wind')),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedForecastTechnology = value);
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Solar radiation (kWh/m²/day)',
                    value: _solarRadiation,
                    min: 4,
                    max: 8.5,
                    divisions: 45,
                    onChanged: (value) =>
                        setState(() => _solarRadiation = value),
                    valueLabel: _solarRadiation.toStringAsFixed(1),
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Wind speed (m/s)',
                    value: _windSpeed,
                    min: 0,
                    max: 15,
                    divisions: 30,
                    onChanged: (value) => setState(() => _windSpeed = value),
                    valueLabel: _windSpeed.toStringAsFixed(1),
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Average temperature (C)',
                    value: _temperature,
                    min: 0,
                    max: 40,
                    divisions: 40,
                    onChanged: (value) => setState(() => _temperature = value),
                    valueLabel: _temperature.toStringAsFixed(0),
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Panel efficiency',
                    value: _panelEfficiency,
                    min: 0.12,
                    max: 0.28,
                    divisions: 16,
                    onChanged: (value) =>
                        setState(() => _panelEfficiency = value),
                    valueLabel:
                        '${(_panelEfficiency * 100).toStringAsFixed(0)}%',
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Panel area (m²)',
                    value: _panelAreaM2,
                    min: 100,
                    max: 5000,
                    divisions: 49,
                    onChanged: (value) => setState(() => _panelAreaM2 = value),
                    valueLabel: '${_panelAreaM2.toStringAsFixed(0)} m²',
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Turbine rating (kW)',
                    value: _turbineRatingKw,
                    min: 1000,
                    max: 12000,
                    divisions: 22,
                    onChanged: (value) =>
                        setState(() => _turbineRatingKw = value),
                    valueLabel: '${_turbineRatingKw.toStringAsFixed(0)} kW',
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Turbine count',
                    value: _turbineCount.toDouble(),
                    min: 1,
                    max: 8,
                    divisions: 7,
                    onChanged: (value) =>
                        setState(() => _turbineCount = value.toInt()),
                    valueLabel: '$_turbineCount units',
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Capacity factor',
                    value: _capacityFactor,
                    min: 0.1,
                    max: 0.75,
                    divisions: 13,
                    onChanged: (value) =>
                        setState(() => _capacityFactor = value),
                    valueLabel:
                        '${(_capacityFactor * 100).toStringAsFixed(0)}%',
                  ),
                  const SizedBox(height: 12),
                  PowerForecastCard(
                    site: _selectedAiSite,
                    technology: _selectedForecastTechnology,
                    result: aiPowerForecast,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const _SectionTitle(title: 'Ocean Intelligence Predictor'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0x1A0A6C63)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Built for coastal sites such as Walvis Bay, Swakopmund, Lüderitz, and the northern and southern pilot corridors.',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: PortalColors.textSoft),
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Wave height (m)',
                    value: _waveHeight,
                    min: 0,
                    max: 6,
                    divisions: 30,
                    onChanged: (value) => setState(() => _waveHeight = value),
                    valueLabel: _waveHeight.toStringAsFixed(1),
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Ocean current speed (m/s)',
                    value: _currentSpeed,
                    min: 0,
                    max: 5,
                    divisions: 25,
                    onChanged: (value) => setState(() => _currentSpeed = value),
                    valueLabel: _currentSpeed.toStringAsFixed(1),
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Tidal range (m)',
                    value: _tidalRange,
                    min: 0,
                    max: 5,
                    divisions: 25,
                    onChanged: (value) => setState(() => _tidalRange = value),
                    valueLabel: _tidalRange.toStringAsFixed(1),
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Sea-state index',
                    value: _seaStateIndex,
                    min: 0.5,
                    max: 1.0,
                    divisions: 10,
                    onChanged: (value) =>
                        setState(() => _seaStateIndex = value),
                    valueLabel: _seaStateIndex.toStringAsFixed(2),
                  ),
                  const SizedBox(height: 12),
                  OceanIntelligenceCard(
                      site: _selectedAiSite, result: oceanIntelligence),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const _SectionTitle(title: 'AI Site Suitability Engine'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0x1A0A6C63)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: _selectedSuitabilityTechnology,
                    decoration: const InputDecoration(
                      labelText: 'Suitability technology',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                          value: 'Floating Solar',
                          child: Text('Floating Solar')),
                      DropdownMenuItem(
                          value: 'Floating Wind', child: Text('Floating Wind')),
                      DropdownMenuItem(
                          value: 'Floating Gas', child: Text('Floating Gas')),
                      DropdownMenuItem(
                          value: 'Floating Nuclear',
                          child: Text('Floating Nuclear')),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedSuitabilityTechnology = value);
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Legal constraint weight',
                    value: _legalConstraintWeight,
                    min: 0,
                    max: 1,
                    divisions: 20,
                    onChanged: (value) =>
                        setState(() => _legalConstraintWeight = value),
                    valueLabel:
                        '${(_legalConstraintWeight * 100).toStringAsFixed(0)}%',
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Environmental sensitivity',
                    value: _environmentalSensitivity,
                    min: 0,
                    max: 1,
                    divisions: 20,
                    onChanged: (value) =>
                        setState(() => _environmentalSensitivity = value),
                    valueLabel:
                        '${(_environmentalSensitivity * 100).toStringAsFixed(0)}%',
                  ),
                  const SizedBox(height: 10),
                  _SliderCard(
                    label: 'Infrastructure strength',
                    value: _infrastructureWeight,
                    min: 0,
                    max: 1,
                    divisions: 20,
                    onChanged: (value) =>
                        setState(() => _infrastructureWeight = value),
                    valueLabel:
                        '${(_infrastructureWeight * 100).toStringAsFixed(0)}%',
                  ),
                  const SizedBox(height: 12),
                  SiteSuitabilityCard(
                      site: _selectedAiSite, result: siteSuitability),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const _SectionTitle(title: 'Legacy FPU Deployment Simulation'),
            const SizedBox(height: 12),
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                items: FPUSimulationService.namibiaCoastalLocations
                    .map((loc) => DropdownMenuItem(
                          value: loc,
                          child: Text(loc.name),
                        ))
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _selectedLocation = value);
                },
              ),
            ),
            const SizedBox(height: 14),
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
                    onTap: () =>
                        setState(() => _selectedReactorType = ReactorType.smr),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FPUReactorTypeCard(
                    reactorType: ReactorType.floatingNpp,
                    isSelected: _selectedReactorType == ReactorType.floatingNpp,
                    onTap: () => setState(
                        () => _selectedReactorType = ReactorType.floatingNpp),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _SliderCard(
              label: 'Number of FPUs',
              value: _numFPUs.toDouble(),
              min: 1,
              max: 5,
              divisions: 4,
              onChanged: (value) => setState(() => _numFPUs = value.toInt()),
              valueLabel: '$_numFPUs unit${_numFPUs == 1 ? '' : 's'}',
            ),
            const SizedBox(height: 12),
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
            _SliderCard(
              label: 'Energy Demand (MW)',
              value: _energyDemand.toDouble(),
              min: 100,
              max: 2000,
              divisions: 19,
              onChanged: (value) =>
                  setState(() => _energyDemand = value.toInt()),
              valueLabel: '$_energyDemand MW',
            ),
            const SizedBox(height: 20),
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
            if (_result != null) ...[
              const _SectionTitle(title: 'Simulation Results'),
              const SizedBox(height: 12),
              FPURecommendationCard(recommendation: _result!.recommendation),
              const SizedBox(height: 16),
              GeologicalRiskCard(geo: _result!.geo),
              const SizedBox(height: 16),
              EnergyProductionCard(energy: _result!.energy),
              const SizedBox(height: 16),
              EconomicImpactCard(economy: _result!.economy),
              const SizedBox(height: 16),
              EnvironmentalImpactCard(environment: _result!.environment),
              const SizedBox(height: 16),
              _FutureInsightsCard(future: _result!.future),
              const SizedBox(height: 16),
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
    final summary = '''
FPU Deployment Simulation Results

Location: ${_selectedLocation.name}
Configuration: $_numFPUs × ${_selectedReactorType == ReactorType.smr ? 'SMR (70 MW)' : 'Floating NPP (500 MW)'}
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

    Clipboard.setData(ClipboardData(text: summary));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Results summary copied to clipboard.'),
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
              const Icon(Icons.travel_explore_rounded,
                  color: Colors.purple, size: 24),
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

class _NamibiaSiteMapCard extends StatefulWidget {
  final List<NamibiaSiteProfile> sites;
  final NamibiaSiteProfile selectedSite;
  final ValueChanged<NamibiaSiteProfile> onSelected;

  const _NamibiaSiteMapCard({
    required this.sites,
    required this.selectedSite,
    required this.onSelected,
  });

  @override
  State<_NamibiaSiteMapCard> createState() => _NamibiaSiteMapCardState();
}

class _NamibiaSiteMapCardState extends State<_NamibiaSiteMapCard> {
  double _zoom = 1.0;

  @override
  Widget build(BuildContext context) {
    final minLat = widget.sites
        .map((site) => site.latitude)
        .reduce((a, b) => a < b ? a : b);
    final maxLat = widget.sites
        .map((site) => site.latitude)
        .reduce((a, b) => a > b ? a : b);
    final minLng = widget.sites
        .map((site) => site.longitude)
        .reduce((a, b) => a < b ? a : b);
    final maxLng = widget.sites
        .map((site) => site.longitude)
        .reduce((a, b) => a > b ? a : b);

    return Container(
      height: 340,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFFEAF6F4), Color(0xFFF7FBFA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0x2A0A6C63)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Tap a Namibia hotspot to seed the AI forecasts',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: PortalColors.textSoft,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Zoom out',
                  onPressed: () =>
                      setState(() => _zoom = (_zoom - 0.15).clamp(0.9, 1.7)),
                  icon: const Icon(Icons.zoom_out_rounded),
                ),
                IconButton(
                  tooltip: 'Reset zoom',
                  onPressed: () => setState(() => _zoom = 1.0),
                  icon: const Icon(Icons.center_focus_strong_rounded),
                ),
                IconButton(
                  tooltip: 'Zoom in',
                  onPressed: () =>
                      setState(() => _zoom = (_zoom + 0.15).clamp(0.9, 1.7)),
                  icon: const Icon(Icons.zoom_in_rounded),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                const Text(
                  'Zoom',
                  style: TextStyle(
                      fontSize: 12,
                      color: PortalColors.textSoft,
                      fontWeight: FontWeight.w600),
                ),
                Expanded(
                  child: Slider(
                    value: _zoom,
                    min: 0.9,
                    max: 1.7,
                    divisions: 8,
                    onChanged: (value) => setState(() => _zoom = value),
                    activeColor: PortalColors.brandPrimary,
                    inactiveColor: Colors.grey[300],
                  ),
                ),
                Text(
                  '${(_zoom * 100).toStringAsFixed(0)}%',
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: InteractiveViewer(
                  minScale: 0.9,
                  maxScale: 1.7,
                  constrained: false,
                  scaleEnabled: true,
                  panEnabled: true,
                  child: SizedBox(
                    width: 760.0 * _zoom,
                    height: 280.0 * _zoom,
                    child: Stack(
                      children: [
                        _MapBackdrop(
                          minLat: minLat,
                          maxLat: maxLat,
                          minLng: minLng,
                          maxLng: maxLng,
                        ),
                        for (final site in widget.sites)
                          Positioned(
                            left: _mapOffset(
                              site,
                              minLat: minLat,
                              maxLat: maxLat,
                              minLng: minLng,
                              maxLng: maxLng,
                            ).dx,
                            top: _mapOffset(
                              site,
                              minLat: minLat,
                              maxLat: maxLat,
                              minLng: minLng,
                              maxLng: maxLng,
                            ).dy,
                            child: _ZoneHeatBlob(
                              layer: _ZoneBlob(
                                dx: 0,
                                dy: 0,
                                size: site.coastal ? 118 : 92,
                                color: _siteColor(site).withValues(alpha: 0.18),
                                label: site.coastal
                                    ? 'Marine corridor'
                                    : 'Reservoir zone',
                              ),
                            ),
                          ),
                        for (final site in widget.sites)
                          Positioned(
                            left: _mapOffset(
                                  site,
                                  minLat: minLat,
                                  maxLat: maxLat,
                                  minLng: minLng,
                                  maxLng: maxLng,
                                ).dx -
                                2,
                            top: _mapOffset(
                                  site,
                                  minLat: minLat,
                                  maxLat: maxLat,
                                  minLng: minLng,
                                  maxLng: maxLng,
                                ).dy -
                                2,
                            child: GestureDetector(
                              onTap: () => widget.onSelected(site),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: site.name == widget.selectedSite.name
                                      ? PortalColors.brandPrimary
                                      : _siteColor(site),
                                  borderRadius: BorderRadius.circular(999),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x24000000),
                                      blurRadius: 10,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      site.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      site.coastal ? 'COAST' : 'DAM',
                                      style: TextStyle(
                                        color: Colors.white
                                            .withValues(alpha: 0.92),
                                        fontSize: 9,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        for (final marker in _neighborMarkers(widget.sites))
                          Positioned(
                            left: marker.x,
                            top: marker.y,
                            child: _GlowMarker(
                              label: marker.label,
                              color: marker.color,
                            ),
                          ),
                        Positioned(
                          left: 16,
                          bottom: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.86),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: const Text(
                              'Green = viable, amber = conditional, red = restricted',
                              style: TextStyle(
                                  fontSize: 11, color: PortalColors.textSoft),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 16,
                          bottom: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.86),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'Selected: ${widget.selectedSite.name}',
                              style: const TextStyle(
                                  fontSize: 11, fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _siteColor(NamibiaSiteProfile site) {
    if (site.legalConstraintIndex >= 0.85) {
      return const Color(0xFFB24836);
    }
    if (site.environmentalSensitivity >= 0.7 ||
        site.legalConstraintIndex >= 0.55) {
      return const Color(0xFFB7891D);
    }
    return const Color(0xFF1B8C5A);
  }

  Offset _mapOffset(
    NamibiaSiteProfile site, {
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
  }) {
    final x = 26 +
        (((site.longitude - minLng) /
                ((maxLng - minLng).abs() < 0.001 ? 1 : maxLng - minLng)) *
            286);
    final y = 40 +
        (((maxLat - site.latitude) /
                ((maxLat - minLat).abs() < 0.001 ? 1 : maxLat - minLat)) *
            182);
    return Offset(x, y);
  }

  List<_MapMarker> _neighborMarkers(List<NamibiaSiteProfile> sites) {
    return sites.map((site) {
      final dx = 32 + ((site.longitude.abs() % 1) * 275);
      final dy = 56 + ((site.latitude.abs() % 1) * 178);
      final label = site.coastal ? 'Hot corridor' : 'Reservoir zone';
      return _MapMarker(
          dx, dy, label, _siteColor(site).withValues(alpha: 0.22));
    }).toList(growable: false);
  }
}

class _MapBackdrop extends StatelessWidget {
  final double minLat;
  final double maxLat;
  final double minLng;
  final double maxLng;

  const _MapBackdrop({
    required this.minLat,
    required this.maxLat,
    required this.minLng,
    required this.maxLng,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: CustomPaint(painter: _GridPainter()),
        ),
        Positioned.fill(
          child: Opacity(
            opacity: 0.55,
            child: CustomPaint(
              painter: _NamibiaSilhouettePainter(),
            ),
          ),
        ),
        const Positioned(
          left: 18,
          top: 12,
          child: _MapLabel(
            title: 'North Coast',
            subtitle: 'marine + wind corridor',
            color: Color(0xFF2A6FA8),
          ),
        ),
        const Positioned(
          right: 18,
          top: 18,
          child: _MapLabel(
            title: 'Reservoir belt',
            subtitle: 'solar-first inland zone',
            color: Color(0xFF1B8C5A),
          ),
        ),
        const Positioned(
          left: 18,
          bottom: 42,
          child: _MapLabel(
            title: 'South Coast',
            subtitle: 'offshore + logistics corridor',
            color: Color(0xFFB7891D),
          ),
        ),
      ],
    );
  }
}

class _MapLabel extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;

  const _MapLabel({
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.w800, color: color),
          ),
          Text(
            subtitle,
            style:
                const TextStyle(fontSize: 10.5, color: PortalColors.textSoft),
          ),
        ],
      ),
    );
  }
}

class _ZoneBlob {
  final double dx;
  final double dy;
  final double size;
  final Color color;
  final String label;

  const _ZoneBlob({
    required this.dx,
    required this.dy,
    required this.size,
    required this.color,
    required this.label,
  });
}

class _ZoneHeatBlob extends StatelessWidget {
  final _ZoneBlob layer;

  const _ZoneHeatBlob({required this.layer});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(-layer.size / 2, -layer.size / 2),
      child: Container(
        width: layer.size,
        height: layer.size,
        decoration: BoxDecoration(
          color: layer.color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: layer.color.withValues(alpha: 0.45),
              blurRadius: 18,
              spreadRadius: 4,
            ),
          ],
        ),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.88),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              layer.label,
              style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlowMarker extends StatelessWidget {
  final String label;
  final Color color;

  const _GlowMarker({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1A000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
        ),
        const SizedBox(height: 2),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            label,
            style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

class _MapMarker {
  final double x;
  final double y;
  final String label;
  final Color color;

  const _MapMarker(this.x, this.y, this.label, this.color);
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x1C0A6C63)
      ..strokeWidth = 1;

    const cols = 6;
    const rows = 5;
    for (var i = 1; i < cols; i++) {
      final x = size.width * (i / cols);
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var i = 1; i < rows; i++) {
      final y = size.height * (i / rows);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _NamibiaSilhouettePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final coastPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF0A6C63), Color(0xFF1D9A89)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final inlandPaint = Paint()
      ..color = const Color(0xFFE8F5F2)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width * 0.74, size.height * 0.14)
      ..quadraticBezierTo(size.width * 0.88, size.height * 0.22,
          size.width * 0.92, size.height * 0.42)
      ..quadraticBezierTo(size.width * 0.90, size.height * 0.62,
          size.width * 0.80, size.height * 0.82)
      ..quadraticBezierTo(size.width * 0.66, size.height * 0.88,
          size.width * 0.53, size.height * 0.80)
      ..quadraticBezierTo(size.width * 0.39, size.height * 0.72,
          size.width * 0.32, size.height * 0.52)
      ..quadraticBezierTo(size.width * 0.26, size.height * 0.34,
          size.width * 0.40, size.height * 0.18)
      ..quadraticBezierTo(size.width * 0.56, size.height * 0.08,
          size.width * 0.74, size.height * 0.14)
      ..close();

    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(0, 0, size.width, size.height),
          const Radius.circular(18)),
      inlandPaint,
    );
    canvas.drawPath(path, coastPaint);

    final lakePaint = Paint()
      ..color = const Color(0x33B9E4F2)
      ..style = PaintingStyle.fill;

    canvas.drawOval(
        Rect.fromLTWH(size.width * 0.48, size.height * 0.33, size.width * 0.12,
            size.height * 0.12),
        lakePaint);
    canvas.drawOval(
        Rect.fromLTWH(size.width * 0.34, size.height * 0.55, size.width * 0.18,
            size.height * 0.12),
        lakePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
