/*
 * Created / Edited by Lukáš Balážik (balazik.junior@gmail.com)
 * Copyright (c) 2026 Marek Gajdoš & Lukáš Balážik
 * All rights reserved.
 *
 * This source code is part of a school project.
 * Redistribution, modification, or use outside the scope
 * of this academic project is not permitted without
 * explicit permission from the author(s).
 */

import 'package:flutter/material.dart';

/// Dialógové okno potvrdzujúce opustenie session pred prechodom na registráciu.
class LeaveSessionDialog extends StatelessWidget {
  /// Vytvorí inštanciu [LeaveSessionDialog].
  const LeaveSessionDialog({super.key});

  /// Pomocná metóda na pohodlné zobrazenie dialógu.
  static Future<bool?> show(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => const LeaveSessionDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Leave session?'),
      content: const Text(
        'Do you want to leave your current session and proceed to registration?',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Continue'),
        ),
      ],
    );
  }
}
