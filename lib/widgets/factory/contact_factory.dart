/*
 * Created / Edited by Marek Gajdoš (gajdosm.sk@gmail.com)
 * Copyright (c) 2026 Marek Gajdoš & Lukáš Balážik
 * All rights reserved.
 *
 * This source code is part of a school project.
 * Redistribution, modification, or use outside the scope
 * of this academic project is not permitted without
 * explicit permission from the author(s).
 */

import 'package:handshake_client/domain/contact.dart';

/// Servisná trieda zabezpečujúca správu a získavanie kontaktov.
class ContactFactory {
  /// Získa zoznam kontaktov (dočasné mock dáta, kým nie je dostupný backend).
  List<Contact> getContacts() {
    return [
      Contact()
        ..id = 1
        ..name = 'Dennis',
      Contact()
        ..id = 2
        ..name = 'Pavol',
      Contact()
        ..id = 3
        ..name = 'Adam',
      Contact()
        ..id = 4
        ..name = 'Lucia',
      Contact()
        ..id = 5
        ..name = 'Lukáš',
      Contact()
        ..id = 6
        ..name = 'Pavlína',
      Contact()
        ..id = 7
        ..name = 'Karolína',
      Contact()
        ..id = 8
        ..name = 'Laura',
    ];
  }
}
