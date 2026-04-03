/// Floating Nuclear Power Units (FPU) Simulation Service
/// 
/// Decision-support engine for FPU deployment analysis across Namibia's coastline.
/// Evaluates across: Geological Safety, Energy Production, Economic Impact, Environmental Impact

import 'dart:math';

class FPULocation {
  final double lat;
  final double lng;
  final String name;

  const FPULocation({
    required this.lat,
    required this.lng,
    required this.name,
  });
}

enum ReactorType {
  smr, // Small Modular Reactor (~50-70 MW)
  floatingNpp, // Large Floating NPP (~500+ MW)
}

class FPUSimulationInput {
  final FPULocation location;
  final int numFPUs;
  final ReactorType reactorType;
  final int year;
  final double coastalSensitivity; // 0.0 - 1.0
  final int energyDemand; // MW

  const FPUSimulationInput({
    required this.location,
    required this.numFPUs,
    required this.reactorType,
    required this.year,
    required this.coastalSensitivity,
    required this.energyDemand,
  });
}

class GeologicalAnalysis {
  final double riskScore; // 0-1
  final String riskLevel; // LOW, MODERATE, HIGH
  final String explanation;
  final double earthquakeLikelihood;
  final double tsunamiExposure;

  const GeologicalAnalysis({
    required this.riskScore,
    required this.riskLevel,
    required this.explanation,
    required this.earthquakeLikelihood,
    required this.tsunamiExposure,
  });
}

class EnergyAnalysis {
  final int totalEnergyProduced; // MW
  final double percentageOfDemandCovered; // 0-100
  final String summary;

  const EnergyAnalysis({
    required this.totalEnergyProduced,
    required this.percentageOfDemandCovered,
    required this.summary,
  });
}

class EconomicAnalysis {
  final int jobsCreated;
  final double industrialGrowthPotential; // 0-100
  final int estimatedInvestment; // Million USD
  final double economicScore; // 0-100
  final String summary;

  const EconomicAnalysis({
    required this.jobsCreated,
    required this.industrialGrowthPotential,
    required this.estimatedInvestment,
    required this.economicScore,
    required this.summary,
  });
}

class EnvironmentalAnalysis {
  final double thermalPollutionScore; // 0-100
  final double marineEcosystemStress; // 0-100
  final double environmentalScore; // 0-100 (higher = worse)
  final String impactLevel; // LOW, MODERATE, HIGH
  final String explanation;

  const EnvironmentalAnalysis({
    required this.thermalPollutionScore,
    required this.marineEcosystemStress,
    required this.environmentalScore,
    required this.impactLevel,
    required this.explanation,
  });
}

class FutureInsights {
  final int projectedEnergyDemand2040;
  final double adjustedRiskScore2040;
  final String trendAnalysis;
  final List<String> recommendations;

  const FutureInsights({
    required this.projectedEnergyDemand2040,
    required this.adjustedRiskScore2040,
    required this.trendAnalysis,
    required this.recommendations,
  });
}

class FPURecommendation {
  final double overallScore; // 0-100
  final String recommendation; // SUITABLE, CONDITIONAL, NOT_RECOMMENDED
  final String reasoning;
  final List<String> keyLimitations;
  final List<String> keyBenefits;

  const FPURecommendation({
    required this.overallScore,
    required this.recommendation,
    required this.reasoning,
    required this.keyLimitations,
    required this.keyBenefits,
  });
}

class FPUSimulationResult {
  final GeologicalAnalysis geo;
  final EnergyAnalysis energy;
  final EconomicAnalysis economy;
  final EnvironmentalAnalysis environment;
  final FutureInsights future;
  final FPURecommendation recommendation;

  const FPUSimulationResult({
    required this.geo,
    required this.energy,
    required this.economy,
    required this.environment,
    required this.future,
    required this.recommendation,
  });

  Map<String, dynamic> toJson() {
    return {
      'geo': {
        'riskScore': geo.riskScore,
        'riskLevel': geo.riskLevel,
        'explanation': geo.explanation,
        'earthquakeLikelihood': geo.earthquakeLikelihood,
        'tsunamiExposure': geo.tsunamiExposure,
      },
      'energy': {
        'totalEnergyProduced': energy.totalEnergyProduced,
        'percentageOfDemandCovered': energy.percentageOfDemandCovered,
        'summary': energy.summary,
      },
      'economy': {
        'jobsCreated': economy.jobsCreated,
        'industrialGrowthPotential': economy.industrialGrowthPotential,
        'estimatedInvestment': economy.estimatedInvestment,
        'economicScore': economy.economicScore,
        'summary': economy.summary,
      },
      'environment': {
        'thermalPollutionScore': environment.thermalPollutionScore,
        'marineEcosystemStress': environment.marineEcosystemStress,
        'environmentalScore': environment.environmentalScore,
        'impactLevel': environment.impactLevel,
        'explanation': environment.explanation,
      },
      'future': {
        'projectedEnergyDemand2040': future.projectedEnergyDemand2040,
        'adjustedRiskScore2040': future.adjustedRiskScore2040,
        'trendAnalysis': future.trendAnalysis,
        'recommendations': future.recommendations,
      },
      'recommendation': {
        'overallScore': recommendation.overallScore,
        'recommendation': recommendation.recommendation,
        'reasoning': recommendation.reasoning,
        'keyLimitations': recommendation.keyLimitations,
        'keyBenefits': recommendation.keyBenefits,
      },
    };
  }
}

class FPUSimulationService {
  // Pre-defined coastal locations in Namibia
  static const List<FPULocation> namibiaCoastalLocations = [
    FPULocation(lat: -22.9583, lng: 14.5116, name: 'Walvis Bay'),
    FPULocation(lat: -23.6585, lng: 14.5269, name: 'Swakopmund'),
    FPULocation(lat: -24.7282, lng: 14.6919, name: 'Lüderitz'),
    FPULocation(lat: -21.8277, lng: 14.9277, name: 'Coastal North Zone'),
    FPULocation(lat: -25.2544, lng: 14.7163, name: 'Southern Coastal Zone'),
  ];

  /// Main simulation function
  static FPUSimulationResult simulate(FPUSimulationInput input) {
    final geo = _analyzeGeological(input);
    final energy = _analyzeEnergy(input);
    final economy = _analyzeEconomic(input, energy);
    final environment = _analyzeEnvironmental(input);
    final future = _projectFuture(input, geo);
    final recommendation = _generateRecommendation(geo, energy, economy, environment, future);

    return FPUSimulationResult(
      geo: geo,
      energy: energy,
      economy: economy,
      environment: environment,
      future: future,
      recommendation: recommendation,
    );
  }

  /// 1. GEOLOGICAL SAFETY ANALYSIS
  static GeologicalAnalysis _analyzeGeological(FPUSimulationInput input) {
    // Namibia has low seismic activity
    final earthquakeLikelihood = _calculateEarthquakeRisk(input.location);
    
    // Coastal exposure increases tsunami risk
    final tsunamiExposure = 0.25 + (input.coastalSensitivity * 0.35);
    
    // Calculate composite risk
    final compositeRisk = (earthquakeLikelihood * 0.3) + (tsunamiExposure * 0.4) + 
                          (input.coastalSensitivity * 0.3);

    String riskLevel;
    if (compositeRisk < 0.3) {
      riskLevel = 'LOW';
    } else if (compositeRisk < 0.6) {
      riskLevel = 'MODERATE';
    } else {
      riskLevel = 'HIGH';
    }

    String explanation;
    if (riskLevel == 'LOW') {
      explanation = 'Namibia\'s stable crust and low seismic activity support FPU deployment. '
          'Coastal engineering required for tsunami exposure management.';
    } else if (riskLevel == 'MODERATE') {
      explanation = 'Location shows moderate geological risk. Enhanced structural design '
          'and monitoring systems recommended.';
    } else {
      explanation = 'High-risk location. Extensive geological surveys and specialized '
          'engineering required before deployment.';
    }

    return GeologicalAnalysis(
      riskScore: compositeRisk,
      riskLevel: riskLevel,
      explanation: explanation,
      earthquakeLikelihood: earthquakeLikelihood,
      tsunamiExposure: tsunamiExposure,
    );
  }

  static double _calculateEarthquakeRisk(FPULocation location) {
    // Namibia sits on stable craton; very low seismic baseline
    // Slight variation based on proximity to known fault zones
    const baselineRisk = 0.08;
    
    // Walvis Bay and Swakopmund slightly higher (coastal fault zones)
    if ((location.lat - (-22.9583)).abs() < 0.5 || (location.lat - (-23.6585)).abs() < 0.5) {
      return baselineRisk + 0.05;
    }
    
    return baselineRisk;
  }

  /// 2. ENERGY PRODUCTION ANALYSIS
  static EnergyAnalysis _analyzeEnergy(FPUSimulationInput input) {
    // Power output per FPU based on reactor type
    final powerPerFPU = input.reactorType == ReactorType.smr ? 70 : 500;
    final totalEnergyProduced = input.numFPUs * powerPerFPU;
    
    final percentageOfDemandCovered = 
        (totalEnergyProduced / input.energyDemand * 100).clamp(0, 150).toDouble();

    String summary;
    if (percentageOfDemandCovered >= 100) {
      summary = '${totalEnergyProduced} MW production exceeds demand. '
          'Surplus available for regional export or grid stability.';
    } else if (percentageOfDemandCovered >= 50) {
      summary = '${totalEnergyProduced} MW covers ${percentageOfDemandCovered.toStringAsFixed(1)}% '
          'of demand. Complementary renewable or fossil sources recommended.';
    } else {
      summary = '${totalEnergyProduced} MW covers ${percentageOfDemandCovered.toStringAsFixed(1)}% '
          'of demand. Significant additional capacity needed.';
    }

    return EnergyAnalysis(
      totalEnergyProduced: totalEnergyProduced,
      percentageOfDemandCovered: percentageOfDemandCovered,
      summary: summary,
    );
  }

  /// 3. ECONOMIC IMPACT ANALYSIS
  static EconomicAnalysis _analyzeEconomic(FPUSimulationInput input, EnergyAnalysis energy) {
    // Jobs per FPU: 200-500 depending on reactor type
    final jobsPerFPU = input.reactorType == ReactorType.smr ? 250 : 450;
    final jobsCreated = input.numFPUs * jobsPerFPU;
    
    // Investment per MW: ~5-8M USD per MW
    final investmentPerMW = input.reactorType == ReactorType.smr ? 7 : 6;
    final estimatedInvestment = energy.totalEnergyProduced * investmentPerMW;
    
    // Industrial growth potential based on proximity to ports and energy coverage
    double industrialGrowthPotential = 40.0; // baseline
    
    if (energy.percentageOfDemandCovered >= 100) {
      industrialGrowthPotential += 30;
    } else if (energy.percentageOfDemandCovered >= 50) {
      industrialGrowthPotential += 15;
    }
    
    // Port proximity bonus
    if (input.location.name.contains('Walvis') || input.location.name.contains('Bay')) {
      industrialGrowthPotential += 20;
    }
    
    industrialGrowthPotential = industrialGrowthPotential.clamp(0, 100);

    final economicScore = (jobsCreated / 500 * 20 + 
                          industrialGrowthPotential * 0.6 + 
                          (energy.percentageOfDemandCovered / 100 * 20))
        .clamp(0, 100).toDouble();

    final summary = 'Deployment creates $jobsCreated jobs, '
        '\$$estimatedInvestment million investment, '
        'and ${industrialGrowthPotential.toStringAsFixed(0)}% growth potential.';

    return EconomicAnalysis(
      jobsCreated: jobsCreated,
      industrialGrowthPotential: industrialGrowthPotential,
      estimatedInvestment: estimatedInvestment,
      economicScore: economicScore,
      summary: summary,
    );
  }

  /// 4. ENVIRONMENTAL IMPACT ANALYSIS
  static EnvironmentalAnalysis _analyzeEnvironmental(FPUSimulationInput input) {
    // Thermal pollution scales with number of FPUs and sensitivity
    final thermalPollutionScore = (input.numFPUs * 15 * 
        (0.5 + input.coastalSensitivity)).clamp(0, 100).toDouble();
    
    // Marine ecosystem stress: combination of thermal impact and cumulative load
    final marineEcosystemStress = (thermalPollutionScore * 0.7 + 
        input.coastalSensitivity * 20).clamp(0, 100).toDouble();
    
    final environmentalScore = ((thermalPollutionScore * 0.6 + 
        marineEcosystemStress * 0.4) * (1 + input.numFPUs * 0.1))
        .clamp(0, 100).toDouble();

    String impactLevel;
    if (environmentalScore < 30) {
      impactLevel = 'LOW';
    } else if (environmentalScore < 60) {
      impactLevel = 'MODERATE';
    } else {
      impactLevel = 'HIGH';
    }

    String explanation;
    if (impactLevel == 'LOW') {
      explanation = 'Minimal thermal discharge with established mitigations. '
          'Periodic marine ecosystem monitoring recommended.';
    } else if (impactLevel == 'MODERATE') {
      explanation = 'Thermal discharge and ecosystem stress require active management. '
          'Cooling system optimization and marine life protection protocols essential.';
    } else {
      explanation = 'Significant environmental concerns. Extensive environmental impact '
          'assessment and mitigation infrastructure required.';
    }

    return EnvironmentalAnalysis(
      thermalPollutionScore: thermalPollutionScore,
      marineEcosystemStress: marineEcosystemStress,
      environmentalScore: environmentalScore,
      impactLevel: impactLevel,
      explanation: explanation,
    );
  }

  /// 5. FUTURE PROJECTION (to 2040)
  static FutureInsights _projectFuture(FPUSimulationInput input, GeologicalAnalysis geo) {
    const yearTarget = 2040;
    final yearsFromNow = yearTarget - input.year;
    
    // Energy demand typically grows 2-3% annually
    const annualGrowthRate = 0.025;
    final projectedDemand = (input.energyDemand * 
        pow(1 + annualGrowthRate, yearsFromNow)).toInt();
    
    // Risk scores may adjust with climate change and infrastructure aging
    final adjustedRiskScore = (geo.riskScore * (1 + yearsFromNow * 0.002))
        .clamp(0, 1).toDouble();

    String trendAnalysis;
    if (projectedDemand > input.energyDemand * 1.5) {
      trendAnalysis = 'Energy demand growth of ${((projectedDemand / input.energyDemand - 1) * 100).toStringAsFixed(0)}% '
          'by 2040 suggests FPU fleet expansion opportunities.';
    } else {
      trendAnalysis = 'Moderate energy demand growth through 2040. Current FPU deployment '
          'addresses mid-term energy security goals.';
    }

    final recommendations = [
      'Implement advanced monitoring systems for long-term operational integrity',
      'Develop supply chain resilience for critical reactor components',
      'Plan capacity expansion based on 2040 demand projections',
      'Establish regional marine ecosystem baseline data',
      'Create workforce training programs for sustained FPU operations',
    ];

    return FutureInsights(
      projectedEnergyDemand2040: projectedDemand,
      adjustedRiskScore2040: adjustedRiskScore,
      trendAnalysis: trendAnalysis,
      recommendations: recommendations,
    );
  }

  /// 6. FINAL RECOMMENDATION
  static FPURecommendation _generateRecommendation(
    GeologicalAnalysis geo,
    EnergyAnalysis energy,
    EconomicAnalysis economy,
    EnvironmentalAnalysis environment,
    FutureInsights future,
  ) {
    // Calculate weighted overall score
    final overallScore = (
      (1 - geo.riskScore) * 25 +      // Geological safety (inverse)
      min(energy.percentageOfDemandCovered / 100, 1.0) * 25 +  // Energy contribution
      economy.economicScore * 0.25 +   // Economic benefit
      (1 - environment.environmentalScore / 100) * 25  // Environmental (inverse)
    ).clamp(0, 100).toDouble();

    String recommendation;
    String reasoning;
    
    if (geo.riskLevel == 'HIGH' || environment.impactLevel == 'HIGH') {
      recommendation = 'NOT_RECOMMENDED';
      reasoning = 'High geological or environmental risks outweigh benefits. '
          'Recommend alternative energy sources or different coastal location.';
    } else if (overallScore >= 75) {
      recommendation = 'SUITABLE';
      reasoning = 'Strong viability across all criteria. FPU deployment is recommended '
          'with standard regulatory compliance and operational monitoring.';
    } else if (overallScore >= 50) {
      recommendation = 'CONDITIONAL';
      reasoning = 'Deployment feasible with specific conditions and mitigation measures. '
          'Address identified limitations before proceeding.';
    } else {
      recommendation = 'NOT_RECOMMENDED';
      reasoning = 'Multiple challenges identified. Consider alternative approaches or '
          'site alternatives with better metrics.';
    }

    final keyBenefits = [
      '${energy.totalEnergyProduced} MW clean energy production',
      '${economy.jobsCreated} direct jobs created',
      '\$${economy.estimatedInvestment}M investment stimulus',
      'Supports Namibia\'s 2030 energy security goals',
    ];

    final keyLimitations = [
      'Geological risk level: ${geo.riskLevel}',
      'Environmental impact: ${environment.impactLevel}',
      'Energy covers ${energy.percentageOfDemandCovered.toStringAsFixed(1)}% of demand',
      if (environment.impactLevel == 'HIGH') 'Significant marine ecosystem monitoring required',
    ];

    return FPURecommendation(
      overallScore: overallScore,
      recommendation: recommendation,
      reasoning: reasoning,
      keyLimitations: keyLimitations,
      keyBenefits: keyBenefits,
    );
  }
}
