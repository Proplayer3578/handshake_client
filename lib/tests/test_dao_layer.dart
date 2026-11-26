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

import 'dart:io';

import 'package:handshake_client/dao/chat_thread_dao.dart';
import 'package:handshake_client/dao/contact_dao.dart';
import 'package:handshake_client/dao/findparams/chat_thread_find_params.dart';
import 'package:handshake_client/dao/findparams/contact_find_params.dart';
import 'package:handshake_client/domain/chat_thread.dart';
import 'package:handshake_client/domain/contact.dart';
import 'package:logger/logger.dart';

import '../log.dart';

/// Testovacia trieda pre DAO vrstvu.
///
/// Táto trieda obsahuje sadu testov na overenie funkcionality DAO vrstvy,
/// vrátane operácií vytvorenia, vyhľadávania, aktualizácie a mazania entít.
class TestDaoLayer {
  /// spúšťa postupne všetky testy
  static Future<void> runAll() async {
    await populate();

    sleepCountDown(5);

    await update();

    sleepCountDown(5);

    await updateOrCreate();

    sleepCountDown(5);

    await delete();
  }

  /// Časové odčítavanie sekúnd medzi testami
  static void sleepCountDown(int seconds) {
    final Logger _log = Log().logger;
    for (int i = seconds; i > 0; i--) {
      _log.w("$i...");
      sleep(Duration(seconds: 1));
    }
    _log.w("0...");
  }

  /// Naplní databázu testovacími dátami.
  ///
  /// Vytvorí tri testovacie kontakty (Jano, Adam, Silvia) a pre každý
  /// z nich vytvorí tri chatové vlákna. Následne vypíše všetky vytvorené
  /// entity do logu na overenie správnosti vytvorenia.
  static Future<void> populate() async {
    final Logger _log = Log().logger;
    final ContactDao contactDao = ContactDao();
    final ChatThreadDao chatThreadDao = ChatThreadDao();

    _log.w("!!!THIS IS THE START OF THE DAO LAYER TEST - POPULATE!!!");

    final Contact c1 = Contact()..name = "Jano";
    final Contact c2 = Contact()..name = "Adam";
    final Contact c3 = Contact()..name = "Silvia";

    _log.d("Creating contact entities");
    await contactDao.create(c1);
    await contactDao.create(c2);
    await contactDao.create(c3);

    //
    //  CONTACT-1
    //
    _log.d("Finding contact with name: ${c1.name}");
    List<Contact> entitiesC1 = await contactDao.find(
      ContactFindParams()..name = c1.name,
    );
    _log.d("Found ${entitiesC1.length} entities:");
    for (Contact c in entitiesC1) {
      _log.d('ID: ${c.id}, NAME: ${c.name}');
    }
    final ChatThread ct1 = ChatThread()..contactId = entitiesC1.first.id;
    final ChatThread ct2 = ChatThread()..contactId = entitiesC1.first.id;
    final ChatThread ct3 = ChatThread()..contactId = entitiesC1.first.id;

    //
    //  CONTACT-2
    //
    _log.d("Finding contact with name: ${c2.name}");
    List<Contact> entitiesC2 = await contactDao.find(
      ContactFindParams()..name = c2.name,
    );
    _log.d("Found ${entitiesC2.length} entities:");
    for (Contact c in entitiesC2) {
      _log.d('ID: ${c.id}, NAME: ${c.name}');
    }
    final ChatThread ct4 = ChatThread()..contactId = entitiesC2.first.id;
    final ChatThread ct5 = ChatThread()..contactId = entitiesC2.first.id;
    final ChatThread ct6 = ChatThread()..contactId = entitiesC2.first.id;

    //
    //  CONTACT-3
    //
    _log.d("Finding contact with name ${c3.name}");
    List<Contact> entitiesC3 = await contactDao.find(
      ContactFindParams()..name = c3.name,
    );
    _log.d("Found ${entitiesC3.length} entities:");
    for (Contact c in entitiesC3) {
      _log.d('ID: ${c.id}, NAME: ${c.name}');
    }
    final ChatThread ct7 = ChatThread()..contactId = entitiesC3.first.id;
    final ChatThread ct8 = ChatThread()..contactId = entitiesC3.first.id;
    final ChatThread ct9 = ChatThread()..contactId = entitiesC3.first.id;

    _log.d("Creating ChatThread entities");
    await chatThreadDao.create(ct1);
    await chatThreadDao.create(ct2);
    await chatThreadDao.create(ct3);
    await chatThreadDao.create(ct4);
    await chatThreadDao.create(ct5);
    await chatThreadDao.create(ct6);
    await chatThreadDao.create(ct7);
    await chatThreadDao.create(ct8);
    await chatThreadDao.create(ct9);

    List<ChatThread> chatThreads = await chatThreadDao.find(
      ChatThreadFindParams(),
      findAll: true,
    );
    _log.d("All found ChatThread entities:");
    for (ChatThread ct in chatThreads) {
      _log.d('ID: ${ct.id}, CONTACT_ID: ${ct.contactId}');
    }

    _log.w("!!!THIS IS THE END OF THE DAO LAYER TEST - POPULATE!!!");
  }

  /// Testuje aktualizáciu existujúceho kontaktu v databáze.
  ///
  /// Nájde prvý kontakt v databáze, zmení jeho meno na "Jozef"
  /// a následne overí, či bola aktualizácia úspešná vypísaním
  /// aktualizovaného mena do logu.
  static Future<void> update() async {
    final Logger _log = Log().logger;
    final ContactDao dao = ContactDao();

    _log.w("!!!THIS IS THE START OF THE DAO LAYER TEST - UPDATE!!!");

    List<Contact> contacts = await dao.find(ContactFindParams(), findAll: true);
    Contact c = contacts.first;
    _log.d("Found contact with name ${c.name}");
    c.name = "Jozef";
    await dao.update(c);

    List<Contact> afterUpdate = await dao.find(ContactFindParams()..id = c.id);
    Contact ca = afterUpdate.first;
    _log.d("Name after update: ${ca.name}");

    _log.w("!!!THIS IS THE END OF THE DAO LAYER TEST - UPDATE!!!");
  }

  /// Testuje operáciu updateOrCreate na kontaktoch.
  ///
  /// Táto metóda testuje funkčnosť metódy updateOrCreate z DAO vrstvy:
  /// 1. Vytvorí nový kontakt s menom "Anna" pomocou updateOrCreate
  /// 2. Overí, že kontakt bol úspešne vytvorený
  /// 3. Aktualizuje meno kontaktu na "Dano" pomocou updateOrCreate
  /// 4. Overí, že kontakt bol úspešne aktualizovaný
  static Future<void> updateOrCreate() async {
    final Logger _log = Log().logger;
    final ContactDao dao = ContactDao();

    _log.w("!!!THIS IS THE START OF THE DAO LAYER TEST - UPDATE OR CREATE!!!");

    Contact c1 = Contact()..name = "Anna";
    await dao.updateOrCreate(c1, ContactFindParams());

    List<Contact> result = await dao.find(ContactFindParams()..name = "Anna");
    Contact c2 = result.first;
    _log.d("Found contact with name ${c2.name}");
    c2.name = "Dano";
    await dao.updateOrCreate(c2, ContactFindParams());

    List<Contact> afterUpdate = await dao.find(ContactFindParams()..id = c2.id);
    _log.d("Found contact with name ${afterUpdate.first.name}");

    _log.w("!!!THIS IS THE END OF THE DAO LAYER TEST - UPDATE OR CREATE!!!");
  }

  /// Testuje vymazanie kontaktu z databázy.
  ///
  /// Táto metóda testuje funkčnosť mazania entít z DAO vrstvy:
  /// 1. Načíta všetky kontakty z databázy a vypíše ich počet
  /// 2. Vymaže prvý kontakt zo zoznamu podľa jeho mena
  /// 3. Znovu načíta všetky kontakty a overí, že ich počet sa znížil o 1
  /// 4. Vypíše všetky kontakty pred a po vymazaní do logu
  static Future<void> delete() async {
    final Logger _log = Log().logger;
    final ContactDao dao = ContactDao();

    _log.w("!!!THIS IS THE START OF THE DAO LAYER TEST - DELETE!!!");

    List<Contact> result = await dao.find(ContactFindParams(), findAll: true);
    _log.d('Contact Entities in database:');
    for (Contact c in result) {
      _log.d(c.name);
    }
    _log.d('Count: ${result.length}');

    await dao.delete(ContactFindParams()..name = result.first.name);

    List<Contact> resultAfterDelete = await dao.find(
      ContactFindParams(),
      findAll: true,
    );
    _log.d('Contact Entities in database after delete:');
    for (Contact c in resultAfterDelete) {
      _log.d(c.name);
    }
    _log.d('Count: ${resultAfterDelete.length}');

    _log.w("!!!THIS IS THE END OF THE DAO LAYER TEST - DELETE!!!");
  }
}
