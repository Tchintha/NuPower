import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../api/environment_api.dart';
import '../ui/portal_components.dart';
import '../ui/portal_design.dart';
import '../ui/portal_safety_components.dart';
import 'safety_details_page.dart';

class SafetyPage extends StatefulWidget {
  const SafetyPage({super.key});

  @override
  State<SafetyPage> createState() => _SafetyPageState();
}

class _SafetyPageState extends State<SafetyPage> {
  bool _isLoading = true;
  String? _error;
  String? _notice;
  EnvironmentData? _envData;

  @override
  void initState() {
    super.initState();
    _fetchLiveData();
  }

  Future<void> _fetchLiveData() async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
        _notice = null;
      });

      debugPrint('Checking location services...');
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        debugPrint('Requesting location permissions...');
        permission = await Geolocator.requestPermission();
      }

      Position? position;
      bool usingDefault = false;

      if (serviceEnabled && permission != LocationPermission.denied && permission != LocationPermission.deniedForever) {
        debugPrint('Getting current position (with 10s timeout)...');
        try {
          position = await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.medium,
              timeLimit: Duration(seconds: 10),
            ),
          );
        } catch (e) {
          debugPrint('Error getting current position, trying last known: $e');
          position = await Geolocator.getLastKnownPosition();
        }
      }

      // FALLBACK: If GPS fails or is disabled, use Namibian Uranium Mining region (Rossing Mine)
      if (position == null) {
        debugPrint('Using default location fallback (Rossing Mine, Namibia)');
        usingDefault = true;
        position = Position(
          latitude: -22.4700,
          longitude: 15.0300,
          timestamp: DateTime.now(),
          accuracy: 0,
          altitude: 0,
          heading: 0,
          speed: 0,
          speedAccuracy: 0,
          altitudeAccuracy: 0,
          headingAccuracy: 0,
        );
      }

      debugPrint('Position used: ${position.latitude}, ${position.longitude}');

      final data = await EnvironmentApiService.fetchEnvironmentData(
        position.latitude,
        position.longitude,
      );

      if (mounted) {
        setState(() {
          _envData = data;
          _isLoading = false;
          if (usingDefault) {
            _notice = 'GPS unavailable. Showing data for Namibian Mining Region (Rossing).';
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Failed to load environment data: $e';
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth >= 600;

    return Container(
      decoration: const BoxDecoration(gradient: PortalGradients.pageBackground),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            const PortalSectionHeroCard(
              title: 'Safety, Waste, and Sustainability',
              description:
                  'Namibian uranium operations apply rigorous radiation protection, occupational safety, waste controls, and sustainability programs across the full mining lifecycle.',
            ),
            const SizedBox(height: 16),
            
            // --- Emergency Alerts Section ---
            const EmergencyAlertCard(
              title: 'Status: Normal Operations',
              message: 'All environmental and radiation sensors are reporting normal baseline values across Erongo region.',
              severity: AlertSeverity.info,
              time: 'Just now',
            ),
            
            // --- Environmental Monitoring Section ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Real-Time Environment Sensors',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                ),
                if (_isLoading)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                else
                  IconButton(
                    icon: const Icon(Icons.refresh, size: 20),
                    onPressed: _fetchLiveData,
                  ),
              ],
            ),
            const SizedBox(height: 10),
            
            if (_notice != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, size: 16, color: Colors.blue),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _notice!,
                          style: const TextStyle(fontSize: 12, color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            if (_error != null)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _error!,
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 8),
                    TextButton.icon(
                      onPressed: _fetchLiveData,
                      icon: const Icon(Icons.replay, size: 16),
                      label: const Text('Try Again'),
                      style: TextButton.styleFrom(foregroundColor: Colors.red),
                    ),
                  ],
                ),
              )
            else
              GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWide ? 4 : 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: isWide ? 1.4 : 1.1,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  EnvMonitorWidget(
                    title: 'Air Quality',
                    value: _envData?.airQualityIndex ?? '--',
                    unit: 'MAQI',
                    icon: Icons.air_rounded,
                    statusColor: const Color(0xFF198754),
                    trend: Icons.trending_up,
                  ),
                  EnvMonitorWidget(
                    title: 'Temperature',
                    value: _envData?.temperature ?? '--',
                    unit: '°C',
                    icon: Icons.thermostat_rounded,
                    statusColor: const Color(0xFF0D6EFD),
                    trend: Icons.trending_flat,
                  ),
                  EnvMonitorWidget(
                    title: 'Wind Speed',
                    value: _envData?.windSpeed ?? '--',
                    unit: 'km/h',
                    icon: Icons.storm_rounded,
                    statusColor: const Color(0xFF6C757D),
                    trend: Icons.trending_down,
                  ),
                  EnvMonitorWidget(
                    title: 'UV Index',
                    value: _envData?.uvIndex ?? '--',
                    unit: 'UVI',
                    icon: Icons.wb_sunny_rounded,
                    statusColor: const Color(0xFFDC3545),
                    trend: Icons.trending_up,
                  ),
                ],
              ),
            const SizedBox(height: 24),
            const CreateAlertCard(),
            const SizedBox(height: 16),
            SafetyDeepDiveCard(
              title: 'Detailed Safety & Protocols',
              description: 'Explore our comprehensive radiation safety measures, regulatory compliance standards, and sustainability initiatives.',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const SafetyDetailsPage(),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            
            const PortalStatusNotice(
              text:
                  'Safety is our top priority. Real-time data is monitored 24/7 across all Namibian operations.',
            ),
          ],
        ),
      ),
    );
  }
}

