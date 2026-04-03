import 'package:flutter/material.dart';

import 'portal_design.dart';

class MarketLiveCard extends StatelessWidget {
  const MarketLiveCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.change,
    required this.positive,
  });

  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final String change;
  final bool positive;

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
              Icon(icon, size: 18, color: PortalColors.brandPrimary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 23,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: PortalColors.textSoft,
              fontSize: 12.2,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color:
                  positive ? const Color(0x1A198754) : const Color(0x1AB54545),
            ),
            child: Text(
              change,
              style: TextStyle(
                color: positive
                    ? const Color(0xFF198754)
                    : const Color(0xFFB54545),
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MarketDestinationCard extends StatelessWidget {
  const MarketDestinationCard({
    super.key,
    required this.country,
    required this.value,
    required this.volume,
    required this.share,
    required this.growth,
    required this.description,
  });

  final String country;
  final String value;
  final String volume;
  final String share;
  final String growth;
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
          Row(
            children: [
              Expanded(
                child: Text(
                  country,
                  style: const TextStyle(
                      fontWeight: FontWeight.w800, fontSize: 16),
                ),
              ),
              _Tag(text: share, color: PortalColors.brandPrimary),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: PortalColors.brandPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            volume,
            style: const TextStyle(
              color: PortalColors.textSoft,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          _Tag(text: growth, color: const Color(0xFF198754)),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              color: PortalColors.textSoft,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class MarketCategoryCard extends StatelessWidget {
  const MarketCategoryCard({
    super.key,
    required this.category,
    required this.value,
    required this.share,
    required this.description,
  });

  final String category;
  final String value;
  final String share;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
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
              Expanded(
                child: Text(
                  category,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
              _Tag(text: share, color: const Color(0xFF2A6FB0)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: PortalColors.brandPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            description,
            style: const TextStyle(
              color: PortalColors.textSoft,
              height: 1.35,
              fontSize: 12.2,
            ),
          ),
        ],
      ),
    );
  }
}

class MarketElementComparisonCard extends StatelessWidget {
  const MarketElementComparisonCard({
    super.key,
    required this.name,
    required this.marketSize,
    required this.avgPrice,
    required this.growth,
    required this.driver,
  });

  final String name;
  final String marketSize;
  final String avgPrice;
  final String growth;
  final String driver;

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
          Text(name,
              style:
                  const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
          const SizedBox(height: 8),
          _KVLine(label: 'Market size', value: marketSize),
          const SizedBox(height: 4),
          _KVLine(label: 'Average price', value: avgPrice),
          const SizedBox(height: 4),
          _KVLine(label: 'Growth', value: growth),
          const SizedBox(height: 8),
          Text(
            driver,
            style: const TextStyle(
              color: PortalColors.textSoft,
              height: 1.35,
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

class _KVLine extends StatelessWidget {
  const _KVLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$label: ',
          style: const TextStyle(
            color: PortalColors.textSoft,
            fontWeight: FontWeight.w700,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: PortalColors.textSoft,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
