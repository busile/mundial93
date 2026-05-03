import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';

class OptionalBadge extends StatelessWidget {
  const OptionalBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.amber.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.amber.shade400),
      ),
      child: Text(s.optional,
          style: TextStyle(
              fontSize: 10,
              color: Colors.amber.shade800,
              fontWeight: FontWeight.w600)),
    );
  }
}
