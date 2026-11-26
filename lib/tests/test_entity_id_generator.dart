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

import 'package:handshake_client/generators/id_generator.dart';
import 'package:logger/logger.dart';

import '../log.dart';

/// Testovacia trieda pre generátor identifikátorov entít.
///
/// Táto trieda slúži na otestovanie funkcionality [IdGenerator.entity()],
/// ktorý generuje jedinečné identifikátory pre doménové entity.
class TestEntityIdGenerator {
  /// Spustí test ktorý vypíše niekoľko generovaných ID
  static void run() {
    final Logger _log = Log().logger;
    _log.w("!!!THIS IS THE START OF ENTITY ID GENERATOR TEST!!!");
    for (int i = 0; i <= 10; i++) {
      _log.d(IdGenerator.entity());
    }
    _log.w("!!!THIS IS THE END OF ENTITY ID GENERATOR TEST!!!");
  }
}
