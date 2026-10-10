/*
 * Created / Edited by Lukáš Balážik (balazik.junior@gmail.com)
 * Copyright (c) 2026 Marek Gajdoš & Lukáš Balážik
 * All rights reserved.
 *
 * This source code is part of a school project.
 * Redistribution, modification, or use outside the scope
 * of this academic project is not permitted without
 * explicit permission from the author(s).
 */

import 'package:flutter/material.dart';
import 'package:handshake_client/domain/contact.dart';

/// Hlavná obrazovka aplikácie zobrazujúca zoznam kontaktov a vyhľadávanie.
///
/// Poskytuje používateľské rozhranie pre zobrazenie kontaktov,
/// prepínanie režimu vyhľadávania v záhlaví (AppBar) a filtrovanie
/// kontaktov podľa mena v reálnom čase.
class HomeScreen extends StatefulWidget {
  /// Vytvorí inštanciu obrazovky [HomeScreen].
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

/// Stavová trieda pre [HomeScreen], ktorá spravuje zoznam kontaktov a stav vyhľadávania.
class _HomeScreenState extends State<HomeScreen> {
  // NOTE: dočasný init kontaktov dokým nebudeme mať backend
  /// Ukážkový kontakt 1.
  Contact contact1 = Contact()..id = "id1"..name = "Dennis";
  /// Ukážkový kontakt 2.
  Contact contact2 = Contact()..id = "id2"..name = "Pavol";
  /// Ukážkový kontakt 3.
  Contact contact3 = Contact()..id = "id3"..name = "Adam";
  /// Ukážkový kontakt 4.
  Contact contact4 = Contact()..id = "id4"..name = "Lucia";
  /// Ukážkový kontakt 5.
  Contact contact5 = Contact()..id = "id5"..name = "Lukáš";
  /// Ukážkový kontakt 6.
  Contact contact6 = Contact()..id = "id6"..name = "Pavlína";
  /// Ukážkový kontakt 7.
  Contact contact7 = Contact()..id = "id7"..name = "Karolína";
  /// Ukážkový kontakt 8.
  Contact contact8 = Contact()..id = "id8"..name = "Laura";

  /// Zoznam všetkých dostupných kontaktov.
  late List<Contact> contacts = [
    contact1,
    contact2,
    contact3,
    contact4,
    contact5,
    contact6,
    contact7,
    contact8,
  ];

  /// Príznak určujúci, či je aktívny režim vyhľadávania v záhlaví.
  bool _isSearching = false;

  /// Ovládač pre textové pole vyhľadávania.
  final TextEditingController _searchController = TextEditingController();

  /// Aktuálny vyhľadávací dotaz v malých písmenách pre filtrovanie bez ohľadu na veľkosť písmen.
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Pridanie poslucháča na zmeny v textovom poli pre aktualizáciu vyhľadávacieho dotazu
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    // Uvoľnenie zdrojov ovládača textového poľa pre zamedzenie únikov pamäte (memory leaks)
    _searchController.dispose();
    super.dispose();
  }

  /// Vráti zoznam kontaktov vyfiltrovaný podľa zadaného vyhľadávacieho dotazu.
  ///
  /// Ak je dotaz prázdny, vracia všetky kontakty zo zoznamu [contacts].
  /// Inak filtruje kontakty podľa zhody mena bez ohľadu na veľkosť písmen.
  List<Contact> get _filteredContacts {
    if (_searchQuery.isEmpty) return contacts;
    return contacts
      .where((contact) => (contact.name ?? '').toLowerCase().contains(_searchQuery))
      .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Horná lišta (AppBar) s podporou prepínania medzi štandardným zobrazením a vyhľadávaním
      appBar: AppBar(
        title: _isSearching
          // Textové pole vyhľadávania pri aktívnom vyhľadávacom režime
          ? TextField(
            controller: _searchController,
            autofocus: true,
            style: const TextStyle(color: Colors.white, fontSize: 18),
            cursorColor: Colors.white,
            decoration: const InputDecoration(
              hintText: 'Hľadať kontakty...',
              hintStyle: TextStyle(color: Colors.white70),
              border: InputBorder.none,
            ),
          )
          // Štandardný titulok aplikácie
          : Text(
            'Handshake Messenger',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        leading: _isSearching
          // Tlačidlo späť pre zatvorenie vyhľadávania a vyčistenie poľa
          ? IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              setState(() {
                _isSearching = false;
                _searchController.clear();
              });
            },
          )
          // Ikona profilu pri štandardnom zobrazení
          : IconButton(
            icon: const Icon(Icons.account_circle, size: 40),
            color: Colors.white70,
            onPressed: () {
              setState(() {
              });
            },
          ),
        actions: [
          if (_isSearching)
            // Tlačidlo na vymazanie aktuálneho textu vyhľadávania
            IconButton(
              icon: const Icon(Icons.clear, color: Colors.white),
              onPressed: () => _searchController.clear(),
            )
          else
            // Tlačidlo na aktiváciu režimu vyhľadávania
            IconButton(
              onPressed: () {
                setState(() {
                  _isSearching = true;
                });
              },
              icon: const Icon(
                Icons.search,
                size: 30,
                color: Colors.black,
              ),
            ),
          // Tlačidlo pre ďalšie možnosti / kontextové menu
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.more_vert,
              size: 30,
              color: Colors.black,
            ),
          ),
        ],
      ),

      // Hlavné telo obrazovky so zoznamom kontaktov
      body: Column(
        //NOTE: crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Nadpis sekcie kontaktov
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Contacts',
              style: TextStyle(
                color: Colors.black,
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: 15),
          // Zoznam kontaktov (dynamicky filtrovaný)
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) => Container(
                height: 80,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondary,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    // Profilový avatar kontaktu
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 10,
                        right: 20,
                      ),
                      child: Icon(
                        Icons.account_circle,
                        size: 60,
                        color: Colors.white70,
                      ),
                    ),
                    // Detaily kontaktu (meno a posledná správa)
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _filteredContacts[index].name ?? '',
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'latest message',
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              shrinkWrap: true,
              separatorBuilder: (context, index) => SizedBox(height: 25),
              itemCount: _filteredContacts.length,
              scrollDirection: Axis.vertical,
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
              ),
            ),
          ),
        ],
      ),

      // Spodná navigačná lišta (placeholder)
      bottomNavigationBar: BottomAppBar(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        child: Text(
          'Placeholder space',
          style: TextStyle(
            color: Theme.of(context).colorScheme.error,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),

      backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
    );
  }
}
