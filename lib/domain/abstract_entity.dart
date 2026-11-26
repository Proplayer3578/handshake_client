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

/// Abstraktná predloha doménových objektov
/// Obsahuje základ každého doménového objektu
abstract class AbstractEntity<I> {
  /// NÁZOV STĹPCA IDENTIFIKÁTORA ENTITY
  static const String ID = 'ID';

  String get columnId => ID;

  /// IDENTIFIKÁTOR ENTITY
  I? id;

  /// KOPIROVACIÍ KONŠTRUKTOR
  AbstractEntity<I> copy();

  /// KONVERTUJE AKTUÁLNU INŠTANCIU NA REPREZENTÁCIU V PODOBE MAPY
  Map<String, dynamic> toMap();
}
