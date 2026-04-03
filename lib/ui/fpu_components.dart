import 'package:flutter/material.dart';
import '../backend/fpu_simulation_service.dart';

/// FPU Reactor Type Display Card
class FPUReactorTypeCard extends StatelessWidget {
  final ReactorType reactorType;
  final bool isSelected;
  final VoidCallback onTap;

  const FPUReactorTypeCard({
    super.key,
    required this.reactorType,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSMR = reactorType == ReactorType.smr;
    final color = isSelected ? const Color(0xFF0A6C63) : Colors.grey[400];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? const Color(0xFF0A6C63) : Colors.grey[300]!,
            width: isSelected ? 2.5 : 1.5,
          ),
          borderRadius: BorderRadius.circular(14),
          color: isSelected ? const Color(0xFF0A6C63).withValues(alpha: 0.05) : Colors.transparent,
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSMR ? Icons.lightbulb : Icons.power_settings_new,
              size: 32,
              color: color,
            ),
            const SizedBox(height: 10),
            Text(
              isSMR ? 'SMR\n(70 MW)' : 'Floating NPP\n(500 MW)',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Geological Risk Display Card
class GeologicalRiskCard extends StatelessWidget {
  final GeologicalAnalysis geo;

  const GeologicalRiskCard({super.key, required this.geo});

  Color _getRiskColor() {
    switch (geo.riskLevel) {
      case 'LOW':
        return Colors.green;
      case 'MODERATE':
        return Colors.orange;
      case 'HIGH':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final riskColor = _getRiskColor();

    return Container(
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(color: riskColor, width: 4),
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
              Icon(Icons.security, color: riskColor, size: 24),
              const SizedBox(width: 10),
              Text(
                'Geological Risk',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const Spacer(),
              Container(
                decoration: BoxDecoration(
                  color: riskColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                child: Text(
                  geo.riskLevel,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: riskColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: geo.riskScore,
            minHeight: 6,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(riskColor),
            borderRadius: BorderRadius.circular(3),
          ),
          const SizedBox(height: 8),
          Text(
            geo.explanation,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _RiskMetricTile(
                  label: 'Earthquake',
                  value: '${(geo.earthquakeLikelihood * 100).toStringAsFixed(0)}%',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _RiskMetricTile(
                  label: 'Tsunami',
                  value: '${(geo.tsunamiExposure * 100).toStringAsFixed(0)}%',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RiskMetricTile extends StatelessWidget {
  final String label;
  final String value;

  const _RiskMetricTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0A6C63),
            ),
          ),
        ],
      ),
    );
  }
}

/// Energy Production Card
class EnergyProductionCard extends StatelessWidget {
  final EnergyAnalysis energy;

  const EnergyProductionCard({super.key, required this.energy});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue[50]!, Colors.blue[100]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.blue[300]!,
          width: 1.5,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.flash_on_rounded, color: Colors.blue[700], size: 26),
              const SizedBox(width: 10),
              Text(
                'Energy Production',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Text(
                    '${energy.totalEnergyProduced}',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[700],
                    ),
                  ),
                  const Text(
                    'MW Output',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              Column(
                children: [
                  Text(
                    '${energy.percentageOfDemandCovered.toStringAsFixed(0)}%',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[700],
                    ),
                  ),
                  const Text(
                    'Demand Covered',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            energy.summary,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

/// Economic Impact Card
class EconomicImpactCard extends StatelessWidget {
  final EconomicAnalysis economy;

  const EconomicImpactCard({super.key, required this.economy});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.green[50]!, Colors.green[100]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.green[300]!,
          width: 1.5,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.trending_up_rounded, color: Colors.green[700], size: 26),
              const SizedBox(width: 10),
              Text(
                'Economic Impact',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.1,
            children: [
              _EconomicMetricBox(
                icon: Icons.people_rounded,
                value: '${economy.jobsCreated}',
                label: 'Jobs',
              ),
              _EconomicMetricBox(
                icon: Icons.monetization_on_rounded,
                value: '\$${(economy.estimatedInvestment / 1000).toStringAsFixed(1)}B',
                label: 'Investment',
              ),
              _EconomicMetricBox(
                icon: Icons.bar_chart_rounded,
                value: '${economy.industrialGrowthPotential.toStringAsFixed(0)}%',
                label: 'Growth',
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            economy.summary,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _EconomicMetricBox extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _EconomicMetricBox({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: Colors.green[700]),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 10, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

/// Environmental Impact Card
class EnvironmentalImpactCard extends StatelessWidget {
  final EnvironmentalAnalysis environment;

  const EnvironmentalImpactCard({super.key, required this.environment});

  Color _getImpactColor() {
    switch (environment.impactLevel) {
      case 'LOW':
        return Colors.green;
      case 'MODERATE':
        return Colors.orange;
      case 'HIGH':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final impactColor = _getImpactColor();

    return Container(
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(color: impactColor, width: 4),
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
              Icon(Icons.water_rounded, color: impactColor, size: 24),
              const SizedBox(width: 10),
              Text(
                'Environmental Impact',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const Spacer(),
              Container(
                decoration: BoxDecoration(
                  color: impactColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                child: Text(
                  environment.impactLevel,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: impactColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: environment.environmentalScore / 100,
            minHeight: 6,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(impactColor),
            borderRadius: BorderRadius.circular(3),
          ),
          const SizedBox(height: 8),
          Text(
            environment.explanation,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _ImpactMetricTile(
                  label: 'Thermal',
                  value: '${environment.thermalPollutionScore.toStringAsFixed(0)}/100',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ImpactMetricTile(
                  label: 'Marine Stress',
                  value: '${environment.marineEcosystemStress.toStringAsFixed(0)}/100',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ImpactMetricTile extends StatelessWidget {
  final String label;
  final String value;

  const _ImpactMetricTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0A6C63),
            ),
          ),
        ],
      ),
    );
  }
}

/// Final Recommendation Card
class FPURecommendationCard extends StatelessWidget {
  final FPURecommendation recommendation;

  const FPURecommendationCard({super.key, required this.recommendation});

  Color _getRecommendationColor() {
    switch (recommendation.recommendation) {
      case 'SUITABLE':
        return Colors.green;
      case 'CONDITIONAL':
        return Colors.orange;
      case 'NOT_RECOMMENDED':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getRecommendationIcon() {
    switch (recommendation.recommendation) {
      case 'SUITABLE':
        return Icons.check_circle_rounded;
      case 'CONDITIONAL':
        return Icons.schedule_rounded;
      case 'NOT_RECOMMENDED':
        return Icons.cancel_rounded;
      default:
        return Icons.help;
    }
  }

  @override
  Widget build(BuildContext context) {
    final recommendColor = _getRecommendationColor();
    final recommendIcon = _getRecommendationIcon();

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            recommendColor.withValues(alpha: 0.1),
            recommendColor.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: recommendColor.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(recommendIcon, color: recommendColor, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recommendation',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                    Text(
                      recommendation.recommendation.replaceAll('_', ' '),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: recommendColor,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: recommendColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Text(
                  'Score: ${recommendation.overallScore.toStringAsFixed(0)}/100',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: recommendColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            recommendation.reasoning,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 14),
          if (recommendation.keyBenefits.isNotEmpty) ...[
            Text(
              'Key Benefits',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            ...recommendation.keyBenefits.map((benefit) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  Icon(Icons.check, size: 16, color: Colors.green[600]),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      benefit,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            )),
          ],
          const SizedBox(height: 12),
          if (recommendation.keyLimitations.isNotEmpty) ...[
            Text(
              'Key Limitations',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            ...recommendation.keyLimitations.map((limitation) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  Icon(Icons.warning, size: 16, color: Colors.orange[600]),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      limitation,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            )),
          ],
        ],
      ),
    );
  }
}
