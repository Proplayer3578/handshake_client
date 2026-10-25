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

/// Spodná navigačná lišta pre hlavnú obrazovku [HomeScreen].
class HomeBottomBar extends StatelessWidget {
  /// Spätné volanie pri stlačení tlačidla pre pridanie kontaktu.
  final VoidCallback? onAddContact;

  /// Spätné volanie pri stlačení tlačidla pre odstránenie kontaktu.
  final VoidCallback? onRemoveContact;

  /// Vytvorí inštanciu [HomeBottomBar].
  const HomeBottomBar({
    super.key,
    this.onAddContact,
    this.onRemoveContact,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Theme.of(context).colorScheme.inversePrimary,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            onPressed: onAddContact,
            icon: const Icon(Icons.person_add_alt_1),
            iconSize: 50,
            tooltip: 'Pridať kontakt',
          ),
          IconButton(
            onPressed: onRemoveContact,
            icon: const Icon(Icons.person_remove_alt_1),
            iconSize: 50,
            tooltip: 'Odstrániť kontakt',
          ),
        ],
      ),
    );
  }
}
