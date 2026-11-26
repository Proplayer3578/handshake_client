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
import 'package:handshake_client/domain/chat_thread.dart';
import 'package:handshake_client/domain/mixins/creation_date_aware.dart';
import 'package:handshake_client/domain/mixins/modification_date_aware.dart';
import 'package:handshake_client/dto/changeset.dart';

/// Implementácia [AbstractDao] pre doménový objekt [ChatThread]
class ChatThreadDao extends AbstractDao<ChatThread> {
  @override
  String getTableName() {
    return 'CHAT_THREAD';
  }

  @override
  List<ChangeSet> getChangeSets() {
    List<ChangeSet> changeSets = [
      ChangeSet(
        version: 2,
        name: 'Create table CHAT_THREAD',
        author: 'marek.gajdos',
        origin: ChatThreadDao,
        statement:
            'CREATE TABLE ${getTableName()} ('
            '${AbstractEntity.ID} TEXT PRIMARY KEY, '
            '${ChatThread.CONTACT_ID} TEXT, '
            '${CreationDateAware.CREATION_DATE} INTEGER, '
            '${ModificationDateAware.MODIFICATION_DATE} INTEGER)',
      ),
    ];
    return changeSets;
  }

  @override
  ChatThread mapResultMap(Map<String, dynamic> result) {
    final ChatThread entity = ChatThread();
    entity.id = int.tryParse(result[AbstractEntity.ID]);
    entity.contactId = int.tryParse(result[ChatThread.CONTACT_ID]);
    entity.creationDate = result[CreationDateAware.CREATION_DATE]; //FIXME: treba fixnúť to že nemám prístup k menám stĺpcov z potomkov a musím ísť cez predkov
    entity.modificationDate = result[ModificationDateAware.MODIFICATION_DATE];
    return entity;
  }
}
