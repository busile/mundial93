import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../app_theme.dart';
import '../l10n/app_strings.dart';
import '../models/destination.dart';

class DestinationHeader extends StatelessWidget {
  final Destination destination;
  const DestinationHeader(this.destination, {super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final color = cityColor(destination.city);
    final hotel = destination.hotel;
    final label = s.isHe ? (destination.labelHe ?? destination.label) : destination.label;
    return Container(
      width: double.infinity,
      color: color,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(
            '${s.fmtShort(destination.dateStart)} – ${s.fmtShort(destination.dateEnd)}',
            style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85), fontSize: 13),
          ),
          const SizedBox(height: 4),
          Row(children: [
            Icon(Icons.hotel,
                color: Colors.white.withValues(alpha: 0.8), size: 13),
            const SizedBox(width: 4),
            Text(hotel.name,
                style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85), fontSize: 12)),
          ]),
          const SizedBox(height: 4),
          Row(children: [
            if (hotel.url != null) ...[
              _LinkButton(icon: Icons.language, label: s.website, url: hotel.url!),
              const SizedBox(width: 12),
            ],
            if (hotel.wazeUrl != null) ...[
              _LinkButton(icon: Icons.navigation_outlined, label: s.waze, url: hotel.wazeUrl!),
              const SizedBox(width: 12),
            ],
            if (hotel.mapsUrl != null)
              _LinkButton(icon: Icons.map_outlined, label: s.map, url: hotel.mapsUrl!),
          ]),
        ],
      ),
    );
  }
}

class _LinkButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String url;
  const _LinkButton(
      {required this.icon, required this.label, required this.url});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white.withValues(alpha: 0.9), size: 12),
          const SizedBox(width: 3),
          Text(label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                decoration: TextDecoration.underline,
                decorationColor: Colors.white,
                decorationThickness: 1.5,
              )),
        ],
      ),
    );
  }
}
