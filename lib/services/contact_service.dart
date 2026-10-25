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

import 'package:handshake_client/domain/contact.dart';

/// Servisná trieda zabezpečujúca správu a získavanie kontaktov.
class ContactService {
  /// Získa zoznam kontaktov (dočasné mock dáta, kým nie je dostupný backend).
  List<Contact> getContacts() {
    return [
      Contact()..id = 'id1'..name = 'Dennis',
      Contact()..id = 'id2'..name = 'Pavol',
      Contact()..id = 'id3'..name = 'Adam',
      Contact()..id = 'id4'..name = 'Lucia',
      Contact()..id = 'id5'..name = 'Lukáš',
      Contact()..id = 'id6'..name = 'Pavlína',
      Contact()..id = 'id7'..name = 'Karolína',
      Contact()..id = 'id8'..name = 'Laura',
    ];
  }
}
