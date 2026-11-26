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

import 'package:handshake_client/dao/findparams/abstract_find_params.dart';
import 'package:handshake_client/domain/chat_thread.dart';

/// Implementácia [AbstractFindParams] pre doménový objekt [ChatThread]
class ChatThreadFindParams extends AbstractFindParams<ChatThread> {
  late String? contactId;

  @override
  void clear() {
    clearBase();
    contactId = null;
  }

  @override
  void buildConditions(List<String> conditions) {
    super.buildConditions(conditions);
    addCondition(conditions, ChatThread.CONTACT_ID, contactId);
  }
}
