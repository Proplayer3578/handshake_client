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

/// Formulárový widget pre zadanie IP adresy a portu servera.
class ServerInfoInput extends StatelessWidget {
  /// Ovládač pre pole IP adresy servera.
  final TextEditingController ipController;

  /// Ovládač pre pole portu servera.
  final TextEditingController portController;

  /// Voliteľný focus node pre pole IP adresy.
  final FocusNode? ipFocus;

  /// Voliteľný focus node pre pole portu.
  final FocusNode? portFocus;

  /// Vytvorí inštanciu [ServerInfoInput].
  const ServerInfoInput({
    super.key,
    required this.ipController,
    required this.portController,
    this.ipFocus,
    this.portFocus,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Pole pre IPv4 adresu servera
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: ipController,
              focusNode: ipFocus,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Server IPv4',
                counterText: '',
              ),
              maxLength: 15,
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
            ),
          ),
        ),
        // Pole pre port servera
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: portController,
              focusNode: portFocus,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Port',
                counterText: '',
              ),
              maxLength: 5,
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
            ),
          ),
        ),
      ],
    );
  }
}
