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

import 'package:handshake_client/dao/chat_thread_dao.dart';
import 'package:handshake_client/dao/contact_dao.dart';
import 'package:handshake_client/dto/changeset.dart';
import 'package:handshake_client/log.dart';
import 'package:logger/logger.dart';
import 'package:sqflite/sqflite.dart';

/// Trieda zabezpečujúca pripojenie a správu SQLite databázy.
///
/// Implementuje singleton vzor pre jednoduchý prístup k databázovému spojeniu
/// v celej aplikácii. Zabezpečuje inicializáciu databázy, vykonávanie changesetov
/// a správu verzií databázového schéma.
///
/// Automaticky vytvára novú databázu pri prvom spustení alebo vykonáva upgrade
/// pri zmene verzie databázy pomocou [ChangeSet]ov.
class DatabaseConnector {
  final Logger _log = Log().logger;

  /// Aktuálna verzia databázového schéma.
  ///
  /// Používa sa pri inicializácii databázy a určuje, ktoré [ChangeSet]y
  /// sa majú vykonať pri upgrade databázy. Pri zmene tejto hodnoty sa
  /// automaticky spustí upgrade proces.
  ///
  /// **IMPORTANT:** Pri každom vytvorení nového [ChangeSet]u alebo hociakej
  /// zmene v databázovom schéma je **NUTNÉ** zvýšiť hodnotu tejto premennej o 1!
  ///
  /// **Developer Info:** Táto verzia slúži hlavne na to, aby developer vedel,
  /// aká je posledná verzia databázového schéma. Pri implementácii novej zmeny
  /// v databáze je potrebné vložiť správnu verziu do nového [ChangeSet]u.
  /// Hodnota by mala sedieť s buildNumber v pubspec.yaml.
  final int _currentVersion = 2;

  // SINGLETON VZOR
  static final DatabaseConnector _singleton = DatabaseConnector._internal();

  factory DatabaseConnector() {
    return _singleton;
  }

  DatabaseConnector._internal();

  final List<ChangeSet> _changeSets = [];
  late final String _path;

  late final Database databaseConnection;

  /// Inicializuje databázové spojenie a vykoná potrebné changeSet operácie.
  ///
  /// Vytvorí novú databázu ak neexistuje, alebo vykoná upgrade na novšiu verziu
  /// pomocou [ChangeSet]ov. Zoradí changeSet-y podľa verzie a aplikuje relevantné
  /// zmeny na databázovú schému.
  ///
  /// Počas inicializácie:
  /// - Zoradí všetky changeSet-y podľa verzie
  /// - Nastaví cestu k databázovému súboru
  /// - Otvorí databázové spojenie s aktuálnou verziou
  /// - Pri vytvorení novej databázy vykoná všetky changeSet-y
  /// - Pri upgrade vykoná len changeSet-y s verziou vyššou ako aktuálna
  Future<void> init() async {
    _log.i('Initializing database...');
    //NOTE: získanie changeSetov cez: changeSets.addAll(SomeDao.getChangeSets());

    _changeSets.addAll(ChatThreadDao().getChangeSets());
    _changeSets.addAll(ContactDao().getChangeSets());

    _changeSets.sort((a, b) => a.version.compareTo(b.version));

    _path = '${await getDatabasesPath()}/handshake.db';
    databaseConnection = await openDatabase(
        _path,
        version: _currentVersion,
        onConfigure: (db) async {
          await db.execute('PRAGMA foreign_keys = ON');
          //NOTE: možno nastaviť ďalšie nastavenia čo sú na serveri???
        },
        onCreate: (db, version) async {
          _log.i('No database file found, creating new one.');
          _executeChangeSets(db, _changeSets);
        },
        onUpgrade: (db, oldVersion, newVersion) async {
          _log.i('Database is out of date, upgrading...');
          _changeSets.removeWhere((changeSet) =>
          changeSet.version <= oldVersion);
          _executeChangeSets(db, _changeSets);
        });
  }

  /// Vykoná postupne všetky changeSet-y na databáze.
  ///
  /// Pre každý [ChangeSet] v zozname sa pokúsi vykonať jeho SQL príkaz.
  /// Loguje informácie o vykonávaní a prípadných chybách.
  ///
  /// Parametre:
  /// - [db] - databázové spojenie na ktorom sa vykonajú príkazy
  /// - [changeSets] - zoznam changeSet-ov na vykonanie v danom poradí
  Future<void> _executeChangeSets(Database db,
      List<ChangeSet> changeSets) async {
    for (ChangeSet changeSet in changeSets) {
      _log.d('Executing changeSet: ${changeSet.name}, with version: ${changeSet
          .version}, from: ${changeSet.origin}, made by: ${changeSet.author}');
      try {
        await db.execute(changeSet.statement);
      } catch (e) {
        _log.f('Failed to execute changeSet: ${changeSet
            .name}, with version: ${changeSet.version}, from: ${changeSet
            .origin}, made by: ${changeSet.author}!\n$e');
        throw Exception(e);
      }
    }
  }
}