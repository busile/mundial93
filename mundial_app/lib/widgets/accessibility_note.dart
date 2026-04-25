import 'package:flutter/material.dart';

class AccessibilityNote extends StatelessWidget {
  final String note;
  const AccessibilityNote(this.note, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.accessible, size: 13, color: Color(0xFF00897B)),
            const SizedBox(width: 4),
            Expanded(
              child: Text(note,
                  style: const TextStyle(
                      fontSize: 11, color: Color(0xFF00897B))),
            ),
          ],
        ),
      );
}
