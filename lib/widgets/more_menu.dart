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

/// Možnosti dostupné v kontextovom menu troch bodiek.
enum MoreMenuOption {
  theme,
  language,
  notifications,
  serverStats,
  help,
}

/// Widget kontextového menu pre tri bodky v AppBar-e.
class MoreMenu extends StatelessWidget {
  /// Callback zavolaný pri výbere položky z menu.
  final ValueChanged<MoreMenuOption>? onOptionSelected;

  /// Vytvorí inštanciu [MoreMenu].
  const MoreMenu({
    super.key,
    this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      builder: (BuildContext context, MenuController controller, Widget? child) {
        return IconButton(
          icon: Icon(
            Icons.more_vert,
            size: 30,
            color: Theme.of(context).colorScheme.onSurface,
          ),
          tooltip: 'More options',
          onPressed: () {
            if (controller.isOpen) {
              controller.close();
            } else {
              controller.open();
            }
          },
        );
      },
      menuChildren: [
        MenuItemButton(
          leadingIcon: const Icon(Icons.palette_outlined),
          onPressed: () => onOptionSelected?.call(MoreMenuOption.theme),
          child: const Text('Theme'),
        ),
        MenuItemButton(
          leadingIcon: const Icon(Icons.language_outlined),
          onPressed: () => onOptionSelected?.call(MoreMenuOption.language),
          child: const Text('Language'),
        ),
        MenuItemButton(
          leadingIcon: const Icon(Icons.notifications_outlined),
          onPressed: () => onOptionSelected?.call(MoreMenuOption.notifications),
          child: const Text('Notifications'),
        ),
        MenuItemButton(
          leadingIcon: const Icon(Icons.dns_outlined),
          onPressed: () => onOptionSelected?.call(MoreMenuOption.serverStats),
          child: const Text('Server stats'),
        ),
        MenuItemButton(
          leadingIcon: const Icon(Icons.help_outline),
          onPressed: () => onOptionSelected?.call(MoreMenuOption.help),
          child: const Text('Help'),
        ),
      ],
    );
  }
}
