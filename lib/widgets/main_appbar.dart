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

/// Štandardné záhlavie aplikácie (AppBar).
///
/// Zobrazuje profilovú ikonu, voliteľný titulok, tlačidlo vyhľadávania
/// a tlačidlo s kontextovými možnosťami.
class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Titulok zobrazený v strede AppBaru.
  final String title;

  /// Callback zavolaný pri kliknutí na ikonu vyhľadávania.
  final VoidCallback? onSearchPressed;

  /// Callback zavolaný pri kliknutí na ikonu profilu (ak nie je definovaný [leading]).
  final VoidCallback? onProfilePressed;

  /// Callback zavolaný pri kliknutí na ikonu viacerých možností (more_vert, ak nie je definovaný [moreMenu]).
  final VoidCallback? onMorePressed;

  /// Určuje, či sa má zobraziť ikona vyhľadávania v akciách.
  final bool showSearch;

  /// Voliteľné vlastné akcie, ktoré nahradia predvolené akcie.
  final List<Widget>? actions;

  /// Voliteľný vlastný leading widget (napr. MenuAnchor pre profilové menu).
  final Widget? leading;

  /// Voliteľný vlastný widget pre menu možností (napr. MenuAnchor pre trojbodku).
  final Widget? moreMenu;

  /// Vytvorí inštanciu [MainAppBar].
  const MainAppBar({
    super.key,
    this.title = 'Handshake App',
    this.onSearchPressed,
    this.onProfilePressed,
    this.onMorePressed,
    this.showSearch = true,
    this.actions,
    this.leading,
    this.moreMenu,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onPrimary,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      centerTitle: true,
      backgroundColor: Theme.of(context).colorScheme.primary,
      leading: leading ??
        IconButton(
          icon: const Icon(Icons.account_circle, size: 40),
          color: Theme.of(context).colorScheme.surfaceDim,
          onPressed: onProfilePressed ?? () {},
        ),
      actions: actions ??
        [
          if (showSearch)
            IconButton(
              onPressed: onSearchPressed,
              icon: Icon(
                Icons.search,
                size: 30,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          moreMenu ??
            IconButton(
              onPressed: onMorePressed ?? () {},
              icon: Icon(
                Icons.more_vert,
                size: 30,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
        ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
