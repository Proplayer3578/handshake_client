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
import 'package:handshake_client/domain/contact.dart';

/// Widget reprezentujúci položku kontaktu v zozname kontaktov.
class ContactTile extends StatelessWidget {
  /// Kontakt, ktorého údaje sa zobrazujú.
  final Contact contact;

  /// Voliteľná posledná správa pre náhľad.
  final String? lastMessage;

  /// Čas poslednej správy.
  final String? timestamp;

  /// Spätné volanie pri kliknutí na položku.
  final VoidCallback? onTap;

  /// Vytvorí inštanciu [ContactTile].
  const ContactTile({
    super.key,
    required this.contact,
    this.lastMessage = 'posledná správa',
    this.timestamp = '12:30',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      tileColor: Theme.of(context).colorScheme.secondary,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Icon(
        Icons.account_circle,
        size: 50,
        color: Theme.of(context).colorScheme.surfaceDim,
      ),
      title: Text(
        contact.name ?? '',
        style: TextStyle(
          color: Theme.of(context).colorScheme.surfaceDim,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        lastMessage ?? '',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: Theme.of(context).colorScheme.surfaceDim),
      ),
      trailing: Text(
        timestamp ?? '',
        style: TextStyle(
          color: Theme.of(context).colorScheme.surfaceDim,
          fontSize: 12,
        ),
      ),
      onTap: onTap,
    );
  }
}
