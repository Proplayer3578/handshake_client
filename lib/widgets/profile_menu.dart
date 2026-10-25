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

/// Možnosti dostupné v kontextovom menu profilu.
enum ProfileMenuOption {
  changeName,
  changePassword,
  changeProfilePicture,
  changeAccount,
  createNewAccount,
}

/// Widget kontextového menu profilu zviazaný s ikonou v AppBar-e.
class ProfileMenu extends StatelessWidget {
  /// Callback zavolaný pri výbere položky z menu.
  final ValueChanged<ProfileMenuOption>? onOptionSelected;

  /// Vytvorí inštanciu [ProfileMenu].
  const ProfileMenu({
    super.key,
    this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      builder: (BuildContext context, MenuController controller, Widget? child) {
        return IconButton(
          icon: const Icon(Icons.account_circle, size: 40),
          color: Theme.of(context).colorScheme.surfaceDim,
          tooltip: 'Profile options',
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
          leadingIcon: const Icon(Icons.badge_outlined),
          onPressed: () => onOptionSelected?.call(ProfileMenuOption.changeName),
          child: const Text('Change name'),
        ),
        MenuItemButton(
          leadingIcon: const Icon(Icons.lock_outline),
          onPressed: () => onOptionSelected?.call(ProfileMenuOption.changePassword),
          child: const Text('Change password'),
        ),
        MenuItemButton(
          leadingIcon: const Icon(Icons.photo_camera_outlined),
          onPressed: () => onOptionSelected?.call(ProfileMenuOption.changeProfilePicture),
          child: const Text('Change profile picture'),
        ),
        const Divider(),
        MenuItemButton(
          leadingIcon: const Icon(Icons.switch_account_outlined),
          onPressed: () => onOptionSelected?.call(ProfileMenuOption.changeAccount),
          child: const Text('Change account'),
        ),
        MenuItemButton(
          leadingIcon: const Icon(Icons.person_add_alt_1_outlined),
          onPressed: () => onOptionSelected?.call(ProfileMenuOption.createNewAccount),
          child: const Text('Create new account'),
        ),
      ],
    );
  }
}
