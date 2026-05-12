import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/app_strings.dart';
import '../models/activity.dart';
import 'accessibility_note.dart';
import 'optional_badge.dart';
import 'time_badge.dart';

class ActivityTile extends StatefulWidget {
  final Activity activity;
  const ActivityTile(this.activity, {super.key});

  @override
  State<ActivityTile> createState() => _ActivityTileState();
}

class _ActivityTileState extends State<ActivityTile> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final a = widget.activity;
    final s = S.of(context);
    final name = s.isHe ? (a.nameHe ?? a.name) : a.name;
    final desc = s.isHe ? (a.descriptionHe ?? a.description) : a.description;
    final accessNote = s.isHe
        ? (a.accessibilityNotesHe ?? a.accessibilityNotes)
        : a.accessibilityNotes;
    return InkWell(
      onTap: () => setState(() => _expanded = !_expanded),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TimeBadge(time: a.time, timeWindow: a.timeWindow),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(name,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 14)),
                      ),
                      if (a.isGameEvent)
                        const Padding(
                          padding: EdgeInsets.only(left: 6),
                          child: Text('⚽', style: TextStyle(fontSize: 16)),
                        ),
                      if (a.optional)
                        const Padding(
                          padding: EdgeInsets.only(left: 6),
                          child: OptionalBadge(),
                        ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(a.location,
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF757575))),
                  if (a.mapsUrl != null || a.wazeUrl != null || a.videoUrl != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Row(children: [
                        if (a.wazeUrl != null) ...[
                          _NavLink(icon: Icons.navigation_outlined, label: s.waze, url: a.wazeUrl!),
                          const SizedBox(width: 10),
                        ],
                        if (a.mapsUrl != null) ...[
                          _NavLink(icon: Icons.map_outlined, label: s.map, url: a.mapsUrl!),
                          if (a.videoUrl != null) const SizedBox(width: 10),
                        ],
                        if (a.videoUrl != null)
                          _NavLink(icon: Icons.play_circle_outline, label: s.video, url: a.videoUrl!),
                      ]),
                    ),
                  if (accessNote != null) AccessibilityNote(accessNote),
                  if (_expanded) ...[
                    const SizedBox(height: 6),
                    Text(desc,
                        style: const TextStyle(
                            fontSize: 13, color: Color(0xFF424242))),
                    if (a.driveMin != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Row(children: [
                          const Icon(Icons.directions_car,
                              size: 13, color: Color(0xFF9E9E9E)),
                          const SizedBox(width: 4),
                          Text(s.driveMin(a.driveMin!),
                              style: const TextStyle(
                                  fontSize: 11, color: Color(0xFF9E9E9E))),
                          if (a.distanceKm != null) ...[
                            const Text('  ·  ',
                                style: TextStyle(color: Color(0xFF9E9E9E))),
                            Text('${a.distanceKm!.toStringAsFixed(0)} km',
                                style: const TextStyle(
                                    fontSize: 11, color: Color(0xFF9E9E9E))),
                          ]
                        ]),
                      ),
                    if (a.bookingStatus == 'booked')
                      _chip(s.booked, Colors.green.shade700,
                          Colors.green.shade50),
                    if (a.bookingStatus == 'to_book')
                      _chip(s.bookInAdvance, Colors.orange.shade700,
                          Colors.orange.shade50),
                  ],
                  Align(
                    alignment: Alignment.centerRight,
                    child: Icon(
                      _expanded
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      size: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, Color text, Color bg) => Container(
        margin: const EdgeInsets.only(top: 4),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
            color: bg, borderRadius: BorderRadius.circular(12)),
        child: Text(label,
            style: TextStyle(
                fontSize: 11, color: text, fontWeight: FontWeight.w600)),
      );
}

class _NavLink extends StatelessWidget {
  final IconData icon;
  final String label;
  final String url;
  const _NavLink({required this.icon, required this.label, required this.url});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: const Color(0xFF00897B)),
          const SizedBox(width: 3),
          Text(label,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF00897B),
                decoration: TextDecoration.underline,
                decorationColor: Color(0xFF00897B),
                decorationThickness: 1.5,
              )),
        ],
      ),
    );
  }
}
