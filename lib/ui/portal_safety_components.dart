import 'package:flutter/material.dart';

import 'portal_design.dart';

class SafetyMetricCard extends StatelessWidget {
  const SafetyMetricCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.description,
    required this.status,
  });

  final IconData icon;
  final String title;
  final String value;
  final String description;
  final String status;

  @override
  Widget build(BuildContext context) {
    final bool excellent = status.toLowerCase() == 'excellent';
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: PortalColors.brandPrimary, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 22,
                color: PortalColors.brandPrimary,
              ),
            ),
          ),

          const SizedBox(height: 4),
          Text(
            description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: PortalColors.textSoft,
              fontSize: 12.2,
              height: 1.35,
            ),
          ),

          const SizedBox(height: 10),
          _Tag(
            text: status,
            color:
                excellent ? const Color(0xFF198754) : const Color(0xFF2A6FB0),
          ),
        ],
      ),
    );
  }
}

class SafetyProtocolCard extends StatelessWidget {
  const SafetyProtocolCard({
    super.key,
    required this.icon,
    required this.category,
    required this.measures,
  });

  final IconData icon;
  final String category;
  final List<String> measures;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: PortalColors.brandPrimary, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  category,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (final measure in measures)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: PortalColors.brandPrimary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      measure,
                      style: const TextStyle(
                        color: PortalColors.textSoft,
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class ComplianceStandardCard extends StatelessWidget {
  const ComplianceStandardCard({
    super.key,
    required this.standard,
    required this.description,
    required this.status,
  });

  final String standard;
  final String description;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAF9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  standard,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ),
              _Tag(text: status, color: const Color(0xFF198754)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              color: PortalColors.textSoft,
              fontSize: 12.4,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class EmergencyProcedureCard extends StatelessWidget {
  const EmergencyProcedureCard({
    super.key,
    required this.type,
    required this.response,
    required this.timeframe,
  });

  final String type;
  final String response;
  final String timeframe;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  type,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ),
              _Tag(text: timeframe, color: const Color(0xFF2A6FB0)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            response,
            style: const TextStyle(
              color: PortalColors.textSoft,
              height: 1.35,
              fontSize: 12.4,
            ),
          ),
        ],
      ),
    );
  }
}

class WasteTypeCard extends StatelessWidget {
  const WasteTypeCard({
    super.key,
    required this.type,
    required this.volume,
    required this.management,
    required this.containment,
    required this.monitoring,
  });

  final String type;
  final String volume;
  final String management;
  final String containment;
  final String monitoring;

  @override
  Widget build(BuildContext context) {
    return Container(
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
            type,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
          ),
          const SizedBox(height: 4),
          Text(
            'Annual volume: $volume',
            style: const TextStyle(
              color: PortalColors.textSoft,
              fontSize: 12.5,
            ),
          ),
          const SizedBox(height: 10),
          _KeyValueLine(label: 'Management', value: management),
          const SizedBox(height: 6),
          _KeyValueLine(label: 'Containment', value: containment),
          const SizedBox(height: 6),
          _KeyValueLine(label: 'Monitoring', value: monitoring),
        ],
      ),
    );
  }
}

class ImpactManagementCard extends StatelessWidget {
  const ImpactManagementCard({
    super.key,
    required this.icon,
    required this.category,
    required this.status,
    required this.issues,
    required this.mitigations,
  });

  final IconData icon;
  final String category;
  final String status;
  final List<String> issues;
  final List<String> mitigations;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: PortalColors.brandPrimary, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '$category Impact Management',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ),
              _Tag(text: status, color: const Color(0xFF2A6FB0)),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'Potential Issues',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: Color(0xFFB54545),
            ),
          ),
          const SizedBox(height: 6),
          for (final issue in issues)
            _BulletLine(text: issue, color: const Color(0xFFB54545)),
          const SizedBox(height: 8),
          const Text(
            'Mitigation Measures',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: Color(0xFF1A8A55),
            ),
          ),
          const SizedBox(height: 6),
          for (final item in mitigations)
            _BulletLine(text: item, color: const Color(0xFF1A8A55)),
        ],
      ),
    );
  }
}

class SustainabilityMetricCard extends StatelessWidget {
  const SustainabilityMetricCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String value;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: PortalGradients.featureIcon,
            ),
            child: Icon(icon, color: Colors.white, size: 19),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(
                color: PortalColors.brandPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),

          const SizedBox(height: 4),
          Text(
            description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: PortalColors.textSoft,
              fontSize: 12.2,
              height: 1.35,
            ),
          ),

        ],
      ),
    );
  }
}

class EnergyImpactCard extends StatelessWidget {
  const EnergyImpactCard({
    super.key,
    required this.source,
    required this.metric,
    required this.note,
    required this.color,
  });

  final String source;
  final String metric;
  final String note;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.26),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            source,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 17,
              color: Color(0xFF5A391B),
            ),
          ),

          const SizedBox(height: 4),
          const Text(
            'Per TWh electricity',
            style: TextStyle(
              color: Color(0xB35A391B),
              fontSize: 11.8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            metric,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w900,
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 2),
          Text(
            note,
            style: const TextStyle(
              color: Color(0x995A391B),
              fontSize: 11.5,
            ),
          ),
        ],
      ),
    );
  }
}

class SustainabilityInitiativeCard extends StatelessWidget {
  const SustainabilityInitiativeCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.progress,
  });

  final IconData icon;
  final String title;
  final String description;
  final int progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: PortalGradients.featureIcon,
            ),
            child: Icon(icon, color: Colors.white, size: 19),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: const TextStyle(
              color: PortalColors.textSoft,
              fontSize: 12.4,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text(
                'Progress',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
              const Spacer(),
              Text(
                '$progress%',
                style: const TextStyle(
                  color: PortalColors.brandPrimary,
                  fontWeight: FontWeight.w900,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress / 100,
              minHeight: 8,
              backgroundColor: const Color(0xFFE1ECE9),
              color: PortalColors.brandPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11.5,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _BulletLine extends StatelessWidget {
  const _BulletLine({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: PortalColors.textSoft,
                height: 1.35,
                fontSize: 12.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KeyValueLine extends StatelessWidget {
  const _KeyValueLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          color: PortalColors.textSoft,
          fontSize: 12.4,
          height: 1.35,
        ),
        children: [
          TextSpan(
            text: '$label: ',
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          TextSpan(text: value),
        ],
      ),
    );
  }
}

enum AlertSeverity { info, warning, critical }

class EmergencyAlertCard extends StatelessWidget {
  const EmergencyAlertCard({
    super.key,
    required this.title,
    required this.message,
    required this.severity,
    required this.time,
  });

  final String title;
  final String message;
  final AlertSeverity severity;
  final String time;

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color borderColor;
    Color iconColor;
    IconData icon;

    switch (severity) {
      case AlertSeverity.critical:
        bgColor = const Color(0xFFFEECEB);
        borderColor = const Color(0xFFF5C2C7);
        iconColor = const Color(0xFFDC3545);
        icon = Icons.warning_rounded;
        break;
      case AlertSeverity.warning:
        bgColor = const Color(0xFFFFF3CD);
        borderColor = const Color(0xFFFFECB5);
        iconColor = const Color(0xFFFFC107);
        icon = Icons.priority_high_rounded;
        break;
      case AlertSeverity.info:
      default:
        bgColor = const Color(0xFFE8F4FD);
        borderColor = const Color(0xFFB6D4FE);
        iconColor = const Color(0xFF0D6EFD);
        icon = Icons.info_rounded;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: iconColor.withValues(alpha: 0.9),
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: iconColor.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: TextStyle(
                    color: Colors.black.withValues(alpha: 0.75),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EnvMonitorWidget extends StatelessWidget {
  const EnvMonitorWidget({
    super.key,
    required this.title,
    required this.value,
    required this.unit,
    required this.icon,
    required this.statusColor,
    required this.trend,
  });

  final String title;
  final String value;
  final String unit;
  final IconData icon;
  final Color statusColor;
  final IconData trend;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x1A0A6C63)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: statusColor, size: 18),
              ),
              const Spacer(),
              Icon(trend, color: Colors.grey[400], size: 18),
            ],
          ),
          const SizedBox(height: 8),

          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: PortalColors.textSoft,
            ),
          ),

          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: PortalColors.brandPrimary,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  unit,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: PortalColors.textSoft,
                  ),
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }
}

class SafetyDeepDiveCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onTap;
  final IconData icon;

  const SafetyDeepDiveCard({
    super.key,
    required this.title,
    required this.description,
    required this.onTap,
    this.icon = Icons.arrow_forward_ios_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            colors: [Color(0xFF0F1B21), Color(0xFF1B2D34)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: PortalColors.brandPrimary.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: PortalColors.brandPrimary, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}

class CreateAlertCard extends StatelessWidget {
  const CreateAlertCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _showCreateAlertSheet(context),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xFFF8F4FF), // Very soft purple tint
          border: Border.all(color: const Color(0xFFE8E1F5), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE8E1F5).withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add_alert_rounded, color: Colors.purple, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Trigger Alert System',
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Simulate a new emergency broadcast (Simulation)',
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.keyboard_arrow_right_rounded, color: Colors.black26),
          ],
        ),
      ),
    );
  }

  void _showCreateAlertSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _CreateAlertBottomSheet(),
    );
  }
}

class _CreateAlertBottomSheet extends StatefulWidget {
  const _CreateAlertBottomSheet();

  @override
  State<_CreateAlertBottomSheet> createState() => _CreateAlertBottomSheetState();
}

class _CreateAlertBottomSheetState extends State<_CreateAlertBottomSheet> {
  final _titleController = TextEditingController();
  final _messageController = TextEditingController();
  AlertSeverity _severity = AlertSeverity.info;

  @override
  void dispose() {
    _titleController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Create New Alert',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F1B21),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close_rounded),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.grey[100],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'ALERT SEVERITY',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w900,
              color: Colors.black45,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _SeverityRadio(
                label: 'Info',
                severity: AlertSeverity.info,
                groupValue: _severity,
                color: const Color(0xFF0D6EFD),
                onChanged: (v) => setState(() => _severity = v!),
              ),
              const SizedBox(width: 8),
              _SeverityRadio(
                label: 'Warning',
                severity: AlertSeverity.warning,
                groupValue: _severity,
                color: const Color(0xFFFFC107),
                onChanged: (v) => setState(() => _severity = v!),
              ),
              const SizedBox(width: 8),
              _SeverityRadio(
                label: 'Critical',
                severity: AlertSeverity.critical,
                groupValue: _severity,
                color: const Color(0xFFDC3545),
                onChanged: (v) => setState(() => _severity = v!),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'ALERT TITLE',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w900,
              color: Colors.black45,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              hintText: 'e.g. Seismic Activity Warning',
              filled: true,
              fillColor: Colors.grey[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'DETAILED MESSAGE',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w900,
              color: Colors.black45,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _messageController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Describe the situation and required action...',
              filled: true,
              fillColor: Colors.grey[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: FilledButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.black,
                    content: Text(
                      'Successfully broadcasted: ${_titleController.text}',
                    ),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: PortalColors.brandPrimary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                'Broadcast Alert',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SeverityRadio extends StatelessWidget {
  final String label;
  final AlertSeverity severity;
  final AlertSeverity groupValue;
  final Color color;
  final ValueChanged<AlertSeverity?> onChanged;

  const _SeverityRadio({
    required this.label,
    required this.severity,
    required this.groupValue,
    required this.color,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final selected = severity == groupValue;
    return Expanded(
      child: InkWell(
        onTap: () => onChanged(severity),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? color.withOpacity(0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? color : Colors.grey[300]!,
              width: selected ? 2 : 1,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: selected ? color : Colors.black54,
                fontWeight: selected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }
}


