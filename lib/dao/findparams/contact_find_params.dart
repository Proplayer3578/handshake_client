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
import 'package:handshake_client/domain/contact.dart';

/// Implementácia [AbstractFindParams] pre doménový objekt [Contact]
class ContactFindParams extends AbstractFindParams<Contact> {
  late String? name = null; //NOTE: dočasné pre testovacie účely

  @override
  void clear() {
    clearBase();
    name = null;
  }

  @override
  void buildConditions(List<String> conditions) {
    super.buildConditions(conditions);
    addCondition(conditions, Contact.NAME, name);
  }
}
