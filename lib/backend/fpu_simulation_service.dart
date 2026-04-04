/// Floating Nuclear Power Units (FPU) Simulation Service
///
/// Decision-support engine for FPU deployment analysis across Namibia's coastline.
/// Evaluates across: Geological Safety, Energy Production, Economic Impact, Environmental Impact

import 'dart:math';

class FPULocation {
  final double lat;
  final double lng;
  final String name;
  final String region;
  final int populationApprox;
  final bool coastal;
  final String waterBodyType;
  final double gridAccess;
  final double environmentalSensitivity;

  const FPULocation({
    required this.lat,
    required this.lng,
    required this.name,
    this.region = 'Namibia',
    this.populationApprox = 0,
    this.coastal = false,
    this.waterBodyType = 'Unknown',
    this.gridAccess = 0.5,
    this.environmentalSensitivity = 0.5,
  });
}

class NamibiaSiteProfile {
  final FPULocation location;
  final String waterBodyType;
  final int populationApprox;
  final double solarIrradiance;
  final double windSpeed;
  final double temperature;
  final double waveEnergyIndex;
  final double currentStrengthIndex;
  final double gridAccess;
  final double infrastructureIndex;
  final double environmentalSensitivity;
  final double legalConstraintIndex;

  const NamibiaSiteProfile({
    required this.location,
    required this.waterBodyType,
    required this.populationApprox,
    required this.solarIrradiance,
    required this.windSpeed,
    required this.temperature,
    required this.waveEnergyIndex,
    required this.currentStrengthIndex,
    required this.gridAccess,
    required this.infrastructureIndex,
    required this.environmentalSensitivity,
    required this.legalConstraintIndex,
  });

  String get name => location.name;
  String get region => location.region;
  bool get coastal => location.coastal;
  double get latitude => location.lat;
  double get longitude => location.lng;
}

class PowerForecastInput {
  final NamibiaSiteProfile site;
  final String technology;
  final double solarRadiation;
  final double windSpeed;
  final double temperature;
  final double panelEfficiency;
  final double panelAreaM2;
  final double turbineRatingKw;
  final int turbineCount;
  final double capacityFactor;

  const PowerForecastInput({
    required this.site,
    required this.technology,
    required this.solarRadiation,
    required this.windSpeed,
    required this.temperature,
    required this.panelEfficiency,
    required this.panelAreaM2,
    required this.turbineRatingKw,
    required this.turbineCount,
    required this.capacityFactor,
  });
}

class PowerForecastResult {
  final double hourlyKwh;
  final double dailyKwh;
  final double monthlyKwh;
  final double annualKwh;
  final double adjustedCapacityFactor;
  final List<double> hourlyProfile;
  final List<double> dailyProfile;
  final List<double> monthlyProfile;
  final String summary;
  final List<String> insights;

  const PowerForecastResult({
    required this.hourlyKwh,
    required this.dailyKwh,
    required this.monthlyKwh,
    required this.annualKwh,
    required this.adjustedCapacityFactor,
    required this.hourlyProfile,
    required this.dailyProfile,
    required this.monthlyProfile,
    required this.summary,
    required this.insights,
  });
}

class OceanIntelligenceInput {
  final NamibiaSiteProfile site;
  final double waveHeight;
  final double currentSpeed;
  final double tidalRange;
  final double seaStateIndex;

  const OceanIntelligenceInput({
    required this.site,
    required this.waveHeight,
    required this.currentSpeed,
    required this.tidalRange,
    required this.seaStateIndex,
  });
}

class OceanIntelligenceResult {
  final double waveEnergyPotential;
  final double currentStrength;
  final double marineEnergyScore;
  final String bestZone;
  final String bestTechnology;
  final List<double> seasonalPattern;
  final String summary;
  final List<String> insights;

  const OceanIntelligenceResult({
    required this.waveEnergyPotential,
    required this.currentStrength,
    required this.marineEnergyScore,
    required this.bestZone,
    required this.bestTechnology,
    required this.seasonalPattern,
    required this.summary,
    required this.insights,
  });
}

class SiteSuitabilityInput {
  final NamibiaSiteProfile site;
  final String technology;
  final double solarRadiation;
  final double windSpeed;
  final double legalConstraintWeight;
  final double environmentalSensitivity;
  final double infrastructureWeight;

  const SiteSuitabilityInput({
    required this.site,
    required this.technology,
    required this.solarRadiation,
    required this.windSpeed,
    required this.legalConstraintWeight,
    required this.environmentalSensitivity,
    required this.infrastructureWeight,
  });
}

class SiteSuitabilityResult {
  final double viabilityScore;
  final String verdict;
  final String summary;
  final String bestUseCase;
  final List<String> drivers;
  final List<String> warnings;

  const SiteSuitabilityResult({
    required this.viabilityScore,
    required this.verdict,
    required this.summary,
    required this.bestUseCase,
    required this.drivers,
    required this.warnings,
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
    FPULocation(
      lat: -22.9583,
      lng: 14.5116,
      name: 'Walvis Bay',
      region: 'Erongo',
      populationApprox: 85000,
      coastal: true,
      waterBodyType: 'Port and lagoon interface',
      gridAccess: 0.95,
      environmentalSensitivity: 0.78,
    ),
    FPULocation(
      lat: -23.6585,
      lng: 14.5269,
      name: 'Swakopmund',
      region: 'Erongo',
      populationApprox: 75000,
      coastal: true,
      waterBodyType: 'Coastal urban frontage',
      gridAccess: 0.9,
      environmentalSensitivity: 0.72,
    ),
    FPULocation(
      lat: -24.7282,
      lng: 14.6919,
      name: 'Lüderitz',
      region: 'Karas',
      populationApprox: 15000,
      coastal: true,
      waterBodyType: 'Harbor and offshore corridor',
      gridAccess: 0.82,
      environmentalSensitivity: 0.68,
    ),
    FPULocation(
      lat: -21.8277,
      lng: 14.9277,
      name: 'Coastal North Zone',
      region: 'Kunene',
      populationApprox: 12000,
      coastal: true,
      waterBodyType: 'Open coast',
      gridAccess: 0.68,
      environmentalSensitivity: 0.56,
    ),
    FPULocation(
      lat: -25.2544,
      lng: 14.7163,
      name: 'Southern Coastal Zone',
      region: 'Karas',
      populationApprox: 8000,
      coastal: true,
      waterBodyType: 'Open coast',
      gridAccess: 0.64,
      environmentalSensitivity: 0.6,
    ),
  ];

  static const List<NamibiaSiteProfile> namibiaSiteProfiles = [
    NamibiaSiteProfile(
      location: FPULocation(
        lat: -22.9583,
        lng: 14.5116,
        name: 'Walvis Bay Lagoon',
        region: 'Erongo',
        populationApprox: 85000,
        coastal: true,
        waterBodyType: 'Lagoon and wetland',
        gridAccess: 0.95,
        environmentalSensitivity: 0.96,
      ),
      waterBodyType: 'Lagoon and wetland',
      populationApprox: 85000,
      solarIrradiance: 6.1,
      windSpeed: 8.7,
      temperature: 18.0,
      waveEnergyIndex: 0.74,
      currentStrengthIndex: 0.69,
      gridAccess: 0.95,
      infrastructureIndex: 0.94,
      environmentalSensitivity: 0.96,
      legalConstraintIndex: 0.98,
    ),
    NamibiaSiteProfile(
      location: FPULocation(
        lat: -22.9583,
        lng: 14.5116,
        name: 'Walvis Bay Port',
        region: 'Erongo',
        populationApprox: 85000,
        coastal: true,
        waterBodyType: 'Port corridor',
        gridAccess: 0.95,
        environmentalSensitivity: 0.82,
      ),
      waterBodyType: 'Port corridor',
      populationApprox: 85000,
      solarIrradiance: 6.2,
      windSpeed: 8.8,
      temperature: 18.1,
      waveEnergyIndex: 0.8,
      currentStrengthIndex: 0.72,
      gridAccess: 0.95,
      infrastructureIndex: 0.96,
      environmentalSensitivity: 0.82,
      legalConstraintIndex: 0.62,
    ),
    NamibiaSiteProfile(
      location: FPULocation(
        lat: -23.6585,
        lng: 14.5269,
        name: 'Swakopmund Waterfront',
        region: 'Erongo',
        populationApprox: 75000,
        coastal: true,
        waterBodyType: 'Urban coast',
        gridAccess: 0.9,
        environmentalSensitivity: 0.7,
      ),
      waterBodyType: 'Urban coast',
      populationApprox: 75000,
      solarIrradiance: 6.0,
      windSpeed: 8.5,
      temperature: 17.8,
      waveEnergyIndex: 0.72,
      currentStrengthIndex: 0.66,
      gridAccess: 0.9,
      infrastructureIndex: 0.88,
      environmentalSensitivity: 0.7,
      legalConstraintIndex: 0.52,
    ),
    NamibiaSiteProfile(
      location: FPULocation(
        lat: -24.7282,
        lng: 14.6919,
        name: 'Lüderitz Offshore',
        region: 'Karas',
        populationApprox: 15000,
        coastal: true,
        waterBodyType: 'Open ocean',
        gridAccess: 0.82,
        environmentalSensitivity: 0.66,
      ),
      waterBodyType: 'Open ocean',
      populationApprox: 15000,
      solarIrradiance: 6.4,
      windSpeed: 9.5,
      temperature: 16.8,
      waveEnergyIndex: 0.92,
      currentStrengthIndex: 0.81,
      gridAccess: 0.82,
      infrastructureIndex: 0.8,
      environmentalSensitivity: 0.66,
      legalConstraintIndex: 0.44,
    ),
    NamibiaSiteProfile(
      location: FPULocation(
        lat: -21.8277,
        lng: 14.9277,
        name: 'Coastal North Pilot Zone',
        region: 'Kunene',
        populationApprox: 12000,
        coastal: true,
        waterBodyType: 'Open coast',
        gridAccess: 0.68,
        environmentalSensitivity: 0.5,
      ),
      waterBodyType: 'Open coast',
      populationApprox: 12000,
      solarIrradiance: 6.6,
      windSpeed: 8.2,
      temperature: 19.0,
      waveEnergyIndex: 0.7,
      currentStrengthIndex: 0.61,
      gridAccess: 0.68,
      infrastructureIndex: 0.63,
      environmentalSensitivity: 0.5,
      legalConstraintIndex: 0.38,
    ),
    NamibiaSiteProfile(
      location: FPULocation(
        lat: -25.2544,
        lng: 14.7163,
        name: 'Southern Coastal Zone',
        region: 'Karas',
        populationApprox: 8000,
        coastal: true,
        waterBodyType: 'Open coast',
        gridAccess: 0.64,
        environmentalSensitivity: 0.58,
      ),
      waterBodyType: 'Open coast',
      populationApprox: 8000,
      solarIrradiance: 6.5,
      windSpeed: 8.0,
      temperature: 18.4,
      waveEnergyIndex: 0.76,
      currentStrengthIndex: 0.58,
      gridAccess: 0.64,
      infrastructureIndex: 0.61,
      environmentalSensitivity: 0.58,
      legalConstraintIndex: 0.41,
    ),
    NamibiaSiteProfile(
      location: FPULocation(
        lat: -24.749,
        lng: 15.33,
        name: 'Hardap Dam',
        region: 'Hardap',
        populationApprox: 26000,
        coastal: false,
        waterBodyType: 'Dam',
        gridAccess: 0.7,
        environmentalSensitivity: 0.42,
      ),
      waterBodyType: 'Dam',
      populationApprox: 26000,
      solarIrradiance: 7.2,
      windSpeed: 5.4,
      temperature: 24.0,
      waveEnergyIndex: 0.0,
      currentStrengthIndex: 0.0,
      gridAccess: 0.7,
      infrastructureIndex: 0.66,
      environmentalSensitivity: 0.42,
      legalConstraintIndex: 0.4,
    ),
    NamibiaSiteProfile(
      location: FPULocation(
        lat: -24.67,
        lng: 16.73,
        name: 'Naute Dam',
        region: 'Karas',
        populationApprox: 4000,
        coastal: false,
        waterBodyType: 'Dam',
        gridAccess: 0.62,
        environmentalSensitivity: 0.38,
      ),
      waterBodyType: 'Dam',
      populationApprox: 4000,
      solarIrradiance: 7.0,
      windSpeed: 5.2,
      temperature: 23.0,
      waveEnergyIndex: 0.0,
      currentStrengthIndex: 0.0,
      gridAccess: 0.62,
      infrastructureIndex: 0.58,
      environmentalSensitivity: 0.38,
      legalConstraintIndex: 0.36,
    ),
  ];

  static PowerForecastResult forecastPowerOutput(PowerForecastInput input) {
    final solarPotential =
        input.solarRadiation * input.panelAreaM2 * input.panelEfficiency;
    final temperatureLoss = (1 - ((input.temperature - 25).abs() * 0.005))
        .clamp(0.82, 1.0)
        .toDouble();
    final siteMultiplier = (0.78 +
            input.site.gridAccess * 0.18 +
            input.site.infrastructureIndex * 0.08)
        .clamp(0.65, 1.15)
        .toDouble();
    final windMultiplier = (0.55 + (input.windSpeed / 14).clamp(0.0, 0.75))
        .clamp(0.5, 1.25)
        .toDouble();
    final solarShare = input.technology == 'Floating Wind' ? 0.2 : 0.8;
    final windShare = input.technology == 'Floating Solar' ? 0.15 : 0.85;

    final solarDaily =
        solarPotential * temperatureLoss * siteMultiplier * solarShare;
    final windDaily = input.turbineRatingKw *
        input.turbineCount *
        input.capacityFactor *
        windMultiplier *
        windShare *
        24;
    final dailyKwh = (solarDaily + windDaily).toDouble();
    final hourlyKwh = dailyKwh / 24;
    final monthlyKwh = dailyKwh * 30;
    final annualKwh = dailyKwh * 365;
    final adjustedCapacityFactor =
        ((input.capacityFactor * windMultiplier * siteMultiplier)
                .clamp(0.1, 0.95))
            .toDouble();

    List<double> buildProfile(
        int count, double peakShift, double seasonalScale) {
      return List<double>.generate(count, (index) {
        final normalized = count == 1 ? 0.0 : index / (count - 1);
        final sine = 0.55 + 0.45 * sin((normalized - peakShift) * pi * 2);
        return (dailyKwh * seasonalScale * sine).toDouble();
      });
    }

    final hourlyProfile = List<double>.generate(24, (hour) {
      final daylight = max(0.0, sin(((hour - 6) / 12) * pi));
      final windShape = 0.72 + 0.18 * sin((hour / 24) * pi * 2 + 0.65);
      final baseShape = input.technology == 'Floating Solar'
          ? daylight
          : input.technology == 'Floating Wind'
              ? windShape
              : (daylight * 0.65 + windShape * 0.35);
      return (hourlyKwh * (0.15 + baseShape)).toDouble();
    });

    final dailyProfile = buildProfile(7, 0.2, 0.92);
    final monthlyProfile = List<double>.generate(12, (month) {
      final seasonal = 0.82 + 0.18 * sin(((month / 12) * pi * 2) - 0.8);
      return (monthlyKwh * seasonal).toDouble();
    });

    final insights = <String>[
      'Location: ${input.site.name} (${input.site.region}) with an estimated population focus of ${input.site.populationApprox.toString()} people.',
      'Solar radiation baseline is ${input.solarRadiation.toStringAsFixed(1)} kWh/m²/day and wind speed is ${input.windSpeed.toStringAsFixed(1)} m/s.',
      'Adjusted capacity factor is ${(adjustedCapacityFactor * 100).toStringAsFixed(0)}%, shaped by local infrastructure and climate.',
      if (input.site.waterBodyType.toLowerCase().contains('dam'))
        'Dam-side deployment favors predictable solar output and simpler access to transmission infrastructure.',
      if (input.site.coastal)
        'Coastal exposure can improve wind production but should be balanced against salt corrosion and marine permitting.',
    ];

    final summary =
        'Forecast for ${input.site.name}: ${dailyKwh.toStringAsFixed(0)} kWh/day, '
        '${monthlyKwh.toStringAsFixed(0)} kWh/month, and ${annualKwh.toStringAsFixed(0)} kWh/year using ${input.technology.toLowerCase()}.';

    return PowerForecastResult(
      hourlyKwh: hourlyKwh,
      dailyKwh: dailyKwh,
      monthlyKwh: monthlyKwh,
      annualKwh: annualKwh,
      adjustedCapacityFactor: adjustedCapacityFactor,
      hourlyProfile: hourlyProfile,
      dailyProfile: dailyProfile,
      monthlyProfile: monthlyProfile,
      summary: summary,
      insights: insights,
    );
  }

  static OceanIntelligenceResult analyzeOceanIntelligence(
      OceanIntelligenceInput input) {
    final waveEnergyPotential = (input.waveHeight *
            input.waveHeight *
            input.seaStateIndex *
            18 *
            input.site.waveEnergyIndex)
        .clamp(0, 100)
        .toDouble();
    final currentStrength =
        (input.currentSpeed * input.site.currentStrengthIndex * 12)
            .clamp(0, 100)
            .toDouble();
    final marineEnergyScore = ((waveEnergyPotential * 0.55) +
            (currentStrength * 0.35) +
            (input.tidalRange * 8))
        .clamp(0, 100)
        .toDouble();

    final bestZone = input.site.coastal
        ? (input.site.location.name.contains('Lüderitz')
            ? 'Southern Namibian shelf and offshore corridor'
            : input.site.location.name.contains('Walvis')
                ? 'Walvis Bay offshore corridor'
                : 'Open coastal belt with managed exclusion zones')
        : 'Inland marine energy not recommended';

    final bestTechnology = input.site.coastal
        ? (currentStrength > waveEnergyPotential
            ? 'Tidal/current hybrid'
            : 'Floating wind with marine hybrid support')
        : 'Not suitable for marine energy';

    final seasonalPattern = List<double>.generate(12, (month) {
      final seasonWave = 0.8 + 0.2 * sin(((month / 12) * pi * 2) - 0.4);
      return (marineEnergyScore * seasonWave).clamp(0, 100).toDouble();
    });

    final summary = input.site.coastal
        ? 'Marine intelligence for ${input.site.name}: wave potential ${waveEnergyPotential.toStringAsFixed(0)}/100, current strength ${currentStrength.toStringAsFixed(0)}/100.'
        : '${input.site.name} is inland, so marine energy potential is effectively zero and should be redirected to solar or land-based wind.';

    final insights = <String>[
      'Wave height input: ${input.waveHeight.toStringAsFixed(1)} m, current speed: ${input.currentSpeed.toStringAsFixed(1)} m/s, tidal range: ${input.tidalRange.toStringAsFixed(1)} m.',
      if (input.site.coastal)
        'The strongest marine-energy zones are the open coastal shelf and protected offshore corridors with controlled navigation windows.',
      if (!input.site.coastal)
        'This site does not have a meaningful ocean-energy profile, so the engine suppresses marine recommendations.',
      if (marineEnergyScore >= 70)
        'This is a high-potential marine candidate if environmental and port constraints remain manageable.',
      if (marineEnergyScore < 40)
        'Marine generation is possible only as a niche pilot and will need strong supporting infrastructure.',
    ];

    return OceanIntelligenceResult(
      waveEnergyPotential: waveEnergyPotential,
      currentStrength: currentStrength,
      marineEnergyScore: marineEnergyScore,
      bestZone: bestZone,
      bestTechnology: bestTechnology,
      seasonalPattern: seasonalPattern,
      summary: summary,
      insights: insights,
    );
  }

  static SiteSuitabilityResult evaluateSiteSuitability(
      SiteSuitabilityInput input) {
    final solarFit = input.site.waterBodyType.toLowerCase().contains('dam') ||
            !input.site.coastal
        ? input.solarRadiation * 7.5
        : input.solarRadiation * 5.5;
    final windFit =
        input.site.coastal ? input.windSpeed * 6.2 : input.windSpeed * 3.0;
    final populationBoost =
        (input.site.populationApprox / 120000).clamp(0, 1).toDouble() * 12;
    final gridBoost = input.site.gridAccess * 18;
    final infrastructureBoost = input.infrastructureWeight * 16;
    final legalPenalty =
        input.legalConstraintWeight * 28 + input.site.legalConstraintIndex * 18;
    final environmentalPenalty = input.environmentalSensitivity * 20 +
        input.site.environmentalSensitivity * 8;

    double technologyFit;
    String bestUseCase;
    if (input.technology == 'Floating Solar') {
      technologyFit = solarFit +
          (input.site.waterBodyType.toLowerCase().contains('dam') ? 16 : 4);
      bestUseCase = input.site.waterBodyType.toLowerCase().contains('dam')
          ? 'Reservoir and dam floating solar'
          : 'Distributed coastal solar with water-cooling benefits';
    } else if (input.technology == 'Floating Wind') {
      technologyFit = windFit + (input.site.coastal ? 14 : -8);
      bestUseCase = input.site.coastal
          ? 'Offshore and nearshore wind deployment'
          : 'Wind only as a supplementary inland option';
    } else {
      technologyFit =
          input.site.coastal ? windFit + input.site.waveEnergyIndex * 18 : -12;
      bestUseCase = input.site.coastal
          ? 'Marine hybrid pilot, wave-current and floating wind support'
          : 'Marine energy not suitable';
    }

    final rawScore = 38 +
        technologyFit +
        populationBoost +
        gridBoost +
        infrastructureBoost -
        legalPenalty -
        environmentalPenalty;
    final viabilityScore = rawScore.clamp(0, 100).toDouble();

    String verdict;
    if (legalPenalty >= 35) {
      verdict = 'Restricted';
    } else if (viabilityScore >= 75) {
      verdict = 'Highly viable';
    } else if (viabilityScore >= 50) {
      verdict = 'Conditionally viable';
    } else {
      verdict = 'Low viability';
    }

    final drivers = <String>[
      'Population context: about ${input.site.populationApprox.toString()} people in the catchment area supports grid demand and service planning.',
      'Grid access index is ${(input.site.gridAccess * 100).toStringAsFixed(0)}% and infrastructure readiness is ${(input.infrastructureWeight * 100).toStringAsFixed(0)}%.',
      'Resource fit: solar ${input.solarRadiation.toStringAsFixed(1)} kWh/m²/day and wind ${input.windSpeed.toStringAsFixed(1)} m/s.',
      'Technology/site match: $bestUseCase.',
    ];

    final warnings = <String>[
      if (input.site.legalConstraintIndex > 0.75)
        'Legal sensitivity is high; this site may be restricted or require major approvals.',
      if (input.site.environmentalSensitivity > 0.7)
        'Environmental sensitivity is elevated, so mitigation and monitoring are mandatory.',
      if (input.site.gridAccess < 0.7)
        'Transmission access is limited, so connection cost may erode project value.',
      if (input.technology == 'Floating Nuclear')
        'Nuclear scenarios require much stronger safety, licensing, and public-consent safeguards.',
    ];

    final summary =
        '$verdict for ${input.site.name}: ${viabilityScore.toStringAsFixed(0)}% viable. '
        'The score combines Namibia-specific demand, grid access, resource fit, legal burden, and environmental sensitivity.';

    return SiteSuitabilityResult(
      viabilityScore: viabilityScore,
      verdict: verdict,
      summary: summary,
      bestUseCase: bestUseCase,
      drivers: drivers,
      warnings: warnings,
    );
  }

  /// Main simulation function
  static FPUSimulationResult simulate(FPUSimulationInput input) {
    final geo = _analyzeGeological(input);
    final energy = _analyzeEnergy(input);
    final economy = _analyzeEconomic(input, energy);
    final environment = _analyzeEnvironmental(input);
    final future = _projectFuture(input, geo);
    final recommendation =
        _generateRecommendation(geo, energy, economy, environment, future);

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
    final compositeRisk = (earthquakeLikelihood * 0.3) +
        (tsunamiExposure * 0.4) +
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
      explanation =
          'Namibia\'s stable crust and low seismic activity support FPU deployment. '
          'Coastal engineering required for tsunami exposure management.';
    } else if (riskLevel == 'MODERATE') {
      explanation =
          'Location shows moderate geological risk. Enhanced structural design '
          'and monitoring systems recommended.';
    } else {
      explanation =
          'High-risk location. Extensive geological surveys and specialized '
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
    if ((location.lat - (-22.9583)).abs() < 0.5 ||
        (location.lat - (-23.6585)).abs() < 0.5) {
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
        (totalEnergyProduced / input.energyDemand * 100)
            .clamp(0, 150)
            .toDouble();

    String summary;
    if (percentageOfDemandCovered >= 100) {
      summary = '${totalEnergyProduced} MW production exceeds demand. '
          'Surplus available for regional export or grid stability.';
    } else if (percentageOfDemandCovered >= 50) {
      summary =
          '${totalEnergyProduced} MW covers ${percentageOfDemandCovered.toStringAsFixed(1)}% '
          'of demand. Complementary renewable or fossil sources recommended.';
    } else {
      summary =
          '${totalEnergyProduced} MW covers ${percentageOfDemandCovered.toStringAsFixed(1)}% '
          'of demand. Significant additional capacity needed.';
    }

    return EnergyAnalysis(
      totalEnergyProduced: totalEnergyProduced,
      percentageOfDemandCovered: percentageOfDemandCovered,
      summary: summary,
    );
  }

  /// 3. ECONOMIC IMPACT ANALYSIS
  static EconomicAnalysis _analyzeEconomic(
      FPUSimulationInput input, EnergyAnalysis energy) {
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
    if (input.location.name.contains('Walvis') ||
        input.location.name.contains('Bay')) {
      industrialGrowthPotential += 20;
    }

    industrialGrowthPotential = industrialGrowthPotential.clamp(0, 100);

    final economicScore = (jobsCreated / 500 * 20 +
            industrialGrowthPotential * 0.6 +
            (energy.percentageOfDemandCovered / 100 * 20))
        .clamp(0, 100)
        .toDouble();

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
    final thermalPollutionScore =
        (input.numFPUs * 15 * (0.5 + input.coastalSensitivity))
            .clamp(0, 100)
            .toDouble();

    // Marine ecosystem stress: combination of thermal impact and cumulative load
    final marineEcosystemStress =
        (thermalPollutionScore * 0.7 + input.coastalSensitivity * 20)
            .clamp(0, 100)
            .toDouble();

    final environmentalScore =
        ((thermalPollutionScore * 0.6 + marineEcosystemStress * 0.4) *
                (1 + input.numFPUs * 0.1))
            .clamp(0, 100)
            .toDouble();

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
      explanation =
          'Thermal discharge and ecosystem stress require active management. '
          'Cooling system optimization and marine life protection protocols essential.';
    } else {
      explanation =
          'Significant environmental concerns. Extensive environmental impact '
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
  static FutureInsights _projectFuture(
      FPUSimulationInput input, GeologicalAnalysis geo) {
    const yearTarget = 2040;
    final yearsFromNow = yearTarget - input.year;

    // Energy demand typically grows 2-3% annually
    const annualGrowthRate = 0.025;
    final projectedDemand =
        (input.energyDemand * pow(1 + annualGrowthRate, yearsFromNow)).toInt();

    // Risk scores may adjust with climate change and infrastructure aging
    final adjustedRiskScore =
        (geo.riskScore * (1 + yearsFromNow * 0.002)).clamp(0, 1).toDouble();

    String trendAnalysis;
    if (projectedDemand > input.energyDemand * 1.5) {
      trendAnalysis =
          'Energy demand growth of ${((projectedDemand / input.energyDemand - 1) * 100).toStringAsFixed(0)}% '
          'by 2040 suggests FPU fleet expansion opportunities.';
    } else {
      trendAnalysis =
          'Moderate energy demand growth through 2040. Current FPU deployment '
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
    final overallScore =
        ((1 - geo.riskScore) * 25 + // Geological safety (inverse)
                min(energy.percentageOfDemandCovered / 100, 1.0) *
                    25 + // Energy contribution
                economy.economicScore * 0.25 + // Economic benefit
                (1 - environment.environmentalScore / 100) *
                    25 // Environmental (inverse)
            )
            .clamp(0, 100)
            .toDouble();

    String recommendation;
    String reasoning;

    if (geo.riskLevel == 'HIGH' || environment.impactLevel == 'HIGH') {
      recommendation = 'NOT_RECOMMENDED';
      reasoning = 'High geological or environmental risks outweigh benefits. '
          'Recommend alternative energy sources or different coastal location.';
    } else if (overallScore >= 75) {
      recommendation = 'SUITABLE';
      reasoning =
          'Strong viability across all criteria. FPU deployment is recommended '
          'with standard regulatory compliance and operational monitoring.';
    } else if (overallScore >= 50) {
      recommendation = 'CONDITIONAL';
      reasoning =
          'Deployment feasible with specific conditions and mitigation measures. '
          'Address identified limitations before proceeding.';
    } else {
      recommendation = 'NOT_RECOMMENDED';
      reasoning =
          'Multiple challenges identified. Consider alternative approaches or '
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
      if (environment.impactLevel == 'HIGH')
        'Significant marine ecosystem monitoring required',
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
