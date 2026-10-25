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

/// Vyhľadávacie záhlavie aplikácie (AppBar).
///
/// Poskytuje textové pole pre zadanie vyhľadávacieho dotazu, tlačidlo späť
/// na opustenie režimu vyhľadávania a tlačidlo na vymazanie zadaného textu.
class SearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Ovládač pre textové pole vyhľadávania.
  final TextEditingController controller;

  /// Text nápovedy zobrazený v prázdnom textovom poli.
  final String hintText;

  /// Callback zavolaný pri kliknutí na tlačidlo späť (šípka).
  final VoidCallback? onBack;

  /// Callback zavolaný pri kliknutí na tlačidlo vymazania textu (krížik).
  ///
  /// Ak nie je zadaný, predvolene vymaže text v [controller].
  final VoidCallback? onClear;

  /// Callback zavolaný pri zmene textu vyhľadávania.
  final ValueChanged<String>? onChanged;

  /// Callback zavolaný pri kliknutí na ikonu viacerých možností (more_vert).
  final VoidCallback? onMorePressed;

  /// Voliteľné vlastné akcie, ktoré nahradia predvolené akcie.
  final List<Widget>? actions;

  /// Vytvorí inštanciu [SearchAppBar].
  const SearchAppBar({
    super.key,
    required this.controller,
    this.hintText = 'Hľadať kontakty...',
    this.onBack,
    this.onClear,
    this.onChanged,
    this.onMorePressed,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: TextField(
        controller: controller,
        autofocus: true,
        style: const TextStyle(color: Colors.white, fontSize: 18),
        cursorColor: Colors.white,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.white70),
          border: InputBorder.none,
        ),
        onChanged: onChanged,
      ),
      centerTitle: true,
      backgroundColor: Theme.of(context).colorScheme.primary,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: onBack,
      ),
      actions: actions ??
          [
            IconButton(
              icon: const Icon(Icons.clear, color: Colors.white),
              onPressed: onClear ?? () => controller.clear(),
            ),
            IconButton(
              onPressed: onMorePressed ?? () {},
              icon: const Icon(
                Icons.more_vert,
                size: 30,
                color: Colors.black,
              ),
            ),
          ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
