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

import 'package:handshake_client/domain/abstract_entity.dart';
import 'package:handshake_client/domain/mixins/creation_date_aware.dart';
import 'package:handshake_client/domain/mixins/modification_date_aware.dart';

/// Doménový objekt vlákna správ
class ChatThread extends AbstractEntity<int>
    with CreationDateAware, ModificationDateAware {
  //NOTE: objekt pre správy spravíme potom keď sa budeme venovať databáze
  //NOTE: prípadne ak by si to potreboval pri tvorbe UI chatu tak to sprav alebo mi povedz

  static const String CONTACT_ID = 'CONTACT_ID';

  /// IDENTIFIKÁTOR KONTAKTU
  int? contactId;

  @override
  ChatThread copy() {
    final ChatThread copy = ChatThread();
    return copy
      ..id = id
      ..creationDate = creationDate
      ..modificationDate = modificationDate
      ..contactId = contactId;
  }

  @override
  Map<String, dynamic> toMap() {
    final Map<String, dynamic> map = {
      AbstractEntity.ID: id,
      CreationDateAware.CREATION_DATE: creationDate,
      ModificationDateAware.MODIFICATION_DATE: modificationDate,
      CONTACT_ID: contactId,
    };
    return map;
  }
}
