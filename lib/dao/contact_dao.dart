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

import 'package:handshake_client/dao/abstract_dao.dart';
import 'package:handshake_client/domain/abstract_entity.dart';
import 'package:handshake_client/domain/contact.dart';
import 'package:handshake_client/dto/changeset.dart';

/// Implementácia [AbstractDao] pre doménový objekt [Contact]
class ContactDao extends AbstractDao<Contact> {
  @override
  String getTableName() {
    return 'CONTACT';
  }

  @override
  List<ChangeSet> getChangeSets() {
    List<ChangeSet> changeSets = [
      ChangeSet(
        version: 1,
        name: 'Create table CONTACT',
        author: 'marek.gajdos',
        origin: ContactDao,
        statement:
            'CREATE TABLE ${getTableName()} ('
            '${AbstractEntity.ID} TEXT PRIMARY KEY, '
            '${Contact.NAME} TEXT)',
      ),
    ];
    return changeSets;
  }

  @override
  Contact mapResultMap(Map<String, dynamic> result) {
    final Contact entity = Contact();
    entity.id = int.tryParse(result[AbstractEntity.ID]);
    entity.name = result[Contact.NAME];
    return entity;
  }
}
