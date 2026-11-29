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

/// Doménový objekt reprezentujúci Kontakt
class Contact extends AbstractEntity<int>
    with CreationDateAware, ModificationDateAware {
  /// STĹPEC MENA KONTAKTU
  static const String NAME = 'NAME';

  /// MENO KONTANTU
  String? name;

  @override
  Contact copy() {
    final Contact copy = Contact();
    return copy
      ..id = id
      ..name = name
      ..creationDate = creationDate
      ..modificationDate = modificationDate;
  }

  @override
  Map<String, dynamic> toMap() {
    final Map<String, dynamic> map = {
      AbstractEntity.ID: id,
      NAME: name,
      CreationDateAware.CREATION_DATE: creationDate,
      ModificationDateAware.MODIFICATION_DATE: modificationDate,
    };
    return map;
  }
}
