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

/// Reprezentuje množinu zmien v databáze.
///
/// Táto trieda uchováva informácie o verzii, názve, autorovi,
/// pôvode a SQL príkaze pre danú zmenu v databázovej schéme.
class ChangeSet {
  final int version;
  final String name;
  final String author;
  final Type origin;
  final String statement;

  /// Vytvorí novú inštanciu množiny zmien.
  ///
  /// [version] - číslo verzie tejto zmeny
  /// [name] - názov množiny zmien
  /// [author] - autor zmeny
  /// [origin] - trieda, z ktorej pochádza táto zmena
  /// [statement] - SQL príkaz, ktorý má byť vykonaný
  const ChangeSet({
    required this.version,
    required this.name,
    required this.author,
    required this.origin,
    required this.statement,
  });
}
