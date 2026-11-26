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

//TODO: IMPLEMENT ABSTRACT DAO --> MAREK

import 'package:handshake_client/dao/findparams/abstract_find_params.dart';
import 'package:handshake_client/database_connector.dart';
import 'package:handshake_client/domain/abstract_entity.dart';
import 'package:handshake_client/dto/changeset.dart';
import 'package:handshake_client/generators/id_generator.dart';
import 'package:handshake_client/log.dart';
import 'package:logger/logger.dart';
import 'package:sqflite/sqflite.dart';

/// Abstraktná trieda definujúca Data Access Object (DAO) pre entitu typu [T].
///
/// Poskytuje základné CRUD operácie (Create, Read, Update, Delete) pre prácu
/// s databázovými entitami. Každá podtrieda by mala implementovať špecifické
/// metódy pre mapovanie výsledkov a definíciu tabuľky databázy.
///
/// Typický parameter: [T] - typ entity rozširujúcej [AbstractEntity]
abstract class AbstractDao<T extends AbstractEntity> {
  Database get _db => DatabaseConnector().databaseConnection;
  final Logger _log = Log().logger;

  Future<void> create(T entity) async {
    if (entity.id == null) entity.id = IdGenerator.entity();
    try {
      await _db.insert(getTableName(), entity.toMap());
      _log.i('Successfully created entity of type: $T with id: ${entity.id}');
    } catch (e) {
      _log.e('Failed to create entity of type: $T with id: ${entity.id}!\n$e');
    }
  }

  /// Aktualizuje existujúcu entitu v databáze.
  ///
  /// Metóda aktualizuje všetky polia entity okrem primárneho kľúča (ID),
  /// ktorý sa používa na identifikáciu záznamu určeného na aktualizáciu.
  ///
  /// [entity] - Entita s aktualizovanými hodnotami, ktorá sa má uložiť do databázy.
  ///
  /// Throws [Exception] ak entita neprejde validáciou.
  Future<void> update(T entity) async {
    _validateEntity(entity);
    final Map<String, dynamic> entityMap = entity.toMap();
    entityMap.remove(entity
        .columnId); // odstránenie z ID data-setu pretože ten používame na hľadanie entity ktorú aktualizujeme
    try {
      await _db.update(
          getTableName(), entityMap, where: '${entity.columnId} = ?',
          whereArgs: [entity.id]);
      _log.i('Successfully updated entity of type: $T with id: ${entity.id}');
    } catch (e) {
      _log.e('Failed to update entity of type: $T with id: ${entity.id}');
    }
  }

  /// Vyhľadá entity v databáze na základe zadaných parametrov.
  ///
  /// Metóda vykoná SELECT dotaz na databázu podľa podmienok definovaných
  /// v [fp] a vráti zoznam entít typu [T]. Výsledky sú mapované do
  /// doménových objektov pomocou metódy [mapResultMap].
  ///
  /// [fp] - Parametre vyhľadávania obsahujúce WHERE podmienky a argumenty.
  ///
  /// Returns zoznam nájdených entít alebo `null` v prípade chyby pri vykonávaní dotazu.
  Future<List<T>> find(AbstractFindParams<T> fp, {bool? findAll}) async {
    final List<Map<String, Object?>> foundEntries = [];
    final List<T> results = [];

    // spustenie searchu
    try {
      if (findAll != true) {
        foundEntries.addAll(await _db.query(
            getTableName(), where: fp.where(), whereArgs: fp.params));
      } else {
        foundEntries.addAll(await _db.query(getTableName()));
      }
      _log.i('Successfully executed search query statement of entity type: $T');
    } catch (e) {
      _log.e(
          'Failed to execute search query statement of entity type: $T with table: ${getTableName()} and findParams where:${fp
              .where()}; params:${fp.params}');
      return [];
    }

    // mapovanie výsledkov do domain objektov
    for (int i = 0; i < foundEntries.length; i++) {
      results.add(mapResultMap(foundEntries[i]));
    }

    return results;
  }

  /// Aktualizuje existujúcu entitu v databáze alebo vytvorí novú, ak neexistuje.
  ///
  /// Metóda najprv vyhľadá entitu podľa ID pomocou zadaných parametrov [fp].
  /// Ak entita existuje, aktualizuje ju. Ak neexistuje, vytvorí novú.
  /// V prípade, že sú v databáze nájdené duplikáty (viac ako jedna entita
  /// s rovnakým ID), metóda zaloguje fatálnu chybu a ukončí sa bez vykonania zmien.
  ///
  /// [entity] - Entita, ktorá sa má aktualizovať alebo vytvoriť.
  /// [fp] - Parametre vyhľadávania, ktoré budú použité na hľadanie entity podľa ID.
  Future<void> updateOrCreate(T entity, AbstractFindParams<T> fp) async {
    fp.clear();
    fp.id = entity.id;
    List<T> findResult = [];

    if (entity.id != null) {
      findResult = await find(fp);
    }

    // kontrola duplikátov
    if (findResult.length > 1) {
      _log.f('There are duplicates of entity type $T with id: ${entity.id}');
      return;
    }

    if (findResult.isEmpty) {
      await create(entity);
    } else {
      await update(entity);
    }
  }

  /// Vymaže entity z databázy na základe zadaných parametrov.
  ///
  /// Metóda vykoná DELETE dotaz na databázu podľa podmienok definovaných
  /// v [fp]. Po úspešnom vykonaní operácie zaloguje počet vymazaných entít.
  /// V prípade chyby zaloguje detailné informácie o zlyhaní dotazu.
  ///
  /// [fp] - Parametre vyhľadávania obsahujúce WHERE podmienky a argumenty,
  ///        ktoré určujú, ktoré entity majú byť vymazané.
  Future<void> delete(AbstractFindParams<T> fp) async {
    try {
      final int deletedCount = await _db.delete(
          getTableName(), where: fp.where(), whereArgs: fp.params);
      _log.i('Successfully deleted $deletedCount entities of entity type: $T');
    } catch (e) {
      _log.e(
          'Failed to delete entities with search query statement of entity type: $T with table: ${getTableName()} and findParams where:${fp
              .where()}; params:${fp.params}');
    }
  }

  /// Vráti názov databázovej tabuľky pre entitu typu [T].
  ///
  /// Returns názov tabuľky ako reťazec.
  String getTableName();

  /// Vráti zoznam zmien schémy databázy pre entitu typu [T].
  ///
  /// Metóda poskytuje zoznam [ChangeSet] objektov, ktoré definujú zmeny
  /// databázovej schémy (napr. vytvorenie tabuľky, pridanie stĺpcov, atď.).
  ///
  /// Returns zoznam zmien schémy databázy.
  List<ChangeSet> getChangeSets();

  /// Mapuje výsledok databázového dotazu na doménový objekt typu [T].
  ///
  /// Metóda transformuje mapu [result] získanú z databázy na konkrétnu
  /// entitu typu [T]. Implementácia tejto metódy by mala vytvoriť novú
  /// inštanciu entity a naplniť jej atribúty hodnotami z [result].
  ///
  /// [result] - Mapa obsahujúca údaje získané z databázy.
  ///
  /// Returns inštanciu entity typu [T] s naplnenými hodnotami.
  T mapResultMap(Map<String, dynamic> result);

  /// Validuje entitu pred vykonaním databázovej operácie.
  ///
  /// Metóda kontroluje, či entita spĺňa základné požiadavky pre prácu
  /// s databázou.
  /// V prípade neúspešnej validácie zaloguje fatálnu chybu a vyhodí výnimku.
  ///
  /// [entity] - Entita, ktorá sa má validovať.
  ///
  /// Throws [Exception] ak entita neprejde validáciou.
  void _validateEntity(T entity) {
    // validácia ID
    if (entity.id == null) {
      _log.f('Entity ID cannot be null!');
      throw Exception();
    }
    //note: tuto budú príadné iné validácie
  }
}