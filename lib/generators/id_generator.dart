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

import 'dart:math';

/// Pomocná trieda pre generovanie unikátnych identifikátorov.
///
/// Poskytuje statické metódy na generovanie identifikátorov pre databázové
/// entity. Generované ID sú založené na časovej pečiatke a náhodnom čísle,
/// čo zabezpečuje ich unikátnosť a sortovateľnosť podľa času vytvorenia.
class IdGenerator {
  static final Random _random = Random.secure();

  /// Generuje unikátne int ID pre databázové entity
  static int entity() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final randomPart = _random.nextInt(
      1000000,
    ); // 6-ciferné náhodné číslo (0-999999)

    // Výsledné ID: napr. 1736789123456789012
    return timestamp * 1000000 + randomPart;
  }
}
