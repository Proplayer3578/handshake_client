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
import 'package:handshake_client/log.dart';
import 'package:logger/logger.dart';

/// Abstraktná trieda definujúca parametre pre vyhľadávanie entít typu [T].
///
/// Poskytuje základnú štruktúru pre tvorbu WHERE klauzúl SQL dotazov
/// a správu vyhľadávacích parametrov. Každá podtrieda by mala rozšíriť
/// túto triedu o svoje špecifické vyhľadávacie parametre.
///
/// Typický parameter: [T] - typ entity rozširujúcej [AbstractEntity]
abstract class AbstractFindParams<T extends AbstractEntity> {
  final Logger _log = Log().logger;
  final List<dynamic> params = [];

  late dynamic id = null;

  /// Resetuje všetky vyhľadávacie parametre na ich predvolené hodnoty (null).
  ///
  /// Metóda sa používa na vyčistenie parametrov pred ich opätovným použitím,
  /// čím zabezpečí, že sa do vyhľadávania nedostanú neželané hodnoty
  /// z predchádzajúceho nastavenia.
  ///
  /// Každá podtrieda rozširujúca [AbstractFindParams] MUSÍ prekryť túto metódu
  /// a resetovať svoje špecifické fieldy s volaním `clearBase()`.
  void clear();

  /// Resetuje základné parametre definované v [AbstractFindParams].
  /// Táto metóda by mala byť volaná v `clear()` metóde každej podtriedy.
  void clearBase() {
    id = null;
  }

  /// Vygeneruje WHERE klauzulu SQL dotazu na základe nastavených parametrov.
  ///
  /// Metóda prejde všetky nastavené parametre v tejto triede, zostrojí z nich
  /// WHERE klauzulu a naplní [params] zoznam hodnotami pre SQL prepared statement.
  /// Podmienky sa spájajú operátorom AND.
  ///
  /// Ak nie sú nastavené žiadne vyhľadávacie parametre, zaloguje chybu
  /// a vráti prázdny reťazec.
  String where() {
    List<String> conditions = [];
    buildConditions(conditions);

    if (conditions.isEmpty) {
      _log.e('No search conditions provided in $runtimeType');
      return '';
    }

    return conditions.join(" AND ");
  }

  /// Zostaví zoznam SQL podmienok pre WHERE klauzulu.
  ///
  /// Táto metóda prejde všetky vyhľadávacie parametre definované v triede
  /// a pridá ich do zoznamu [conditions].
  ///
  /// Každá podtrieda rozširujúca [AbstractFindParams] by mala túto metódu
  /// prekryť a pridať svoje vlastné podmienky s volaním `super._buildConditions(conditions)`.
  void buildConditions(List<String> conditions) {
    addCondition(conditions, AbstractEntity.ID, id);
  }

  /// Pridá jednu SQL podmienku do zoznamu, ak je hodnota nastavená.
  ///
  /// Metóda kontroluje, či je hodnota parametra rôzna od null. Ak áno,
  /// pridá SQL podmienku v tvare "column = ?" do zoznamu [conditions]
  /// a hodnotu pridá do zoznamu [params] pre SQL prepared statement.
  void addCondition(List<String> conditions, String column, dynamic value) {
    if (value == null) {
      return;
    }
    conditions.add("$column = ?");
    params.add(value);
  }
}