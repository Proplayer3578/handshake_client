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

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:handshake_client/domain/contact.dart';
import 'package:handshake_client/screens/register_screen.dart';
import 'package:handshake_client/widgets/change_name_bottom_sheet.dart';
import 'package:handshake_client/widgets/change_password_bottom_sheet.dart';
import 'package:handshake_client/widgets/change_profile_picture_bottom_sheet.dart';
import 'package:handshake_client/widgets/contact_tile.dart';
import 'package:handshake_client/widgets/factory/contact_factory.dart';
import 'package:handshake_client/widgets/home_bottom_bar.dart';
import 'package:handshake_client/widgets/language_bottom_sheet.dart';
import 'package:handshake_client/widgets/leave_session_dialog.dart';
import 'package:handshake_client/widgets/main_appbar.dart';
import 'package:handshake_client/widgets/more_menu.dart';
import 'package:handshake_client/widgets/notifications_bottom_sheet.dart';
import 'package:handshake_client/widgets/profile_menu.dart';
import 'package:handshake_client/widgets/search_appbar.dart';
import 'package:handshake_client/widgets/theme_bottom_sheet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final ContactFactory _contactFactory = ContactFactory();
  late List<Contact> contacts;

  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    contacts = _contactFactory.getContacts();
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

  List<Contact> get _filteredContacts {
    if (_searchQuery.isEmpty) return contacts;
    return contacts
      .where((contact) => (contact.name ?? '').toLowerCase().contains(_searchQuery))
      .toList();
  }

  /// Spracovanie vybranej možnosti z profilového menu.
  void _handleProfileMenuOption(ProfileMenuOption option) {
    switch (option) {
      case ProfileMenuOption.changeName:
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) => ChangeNameBottomSheet(
            onConfirm: (newName, password) {
              // TODO: Spracovať zmenu mena na serveri
            },
          ),
        );
        break;
      case ProfileMenuOption.changePassword:
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) => ChangePasswordBottomSheet(
            onConfirm: (oldPassword, newPassword) {
              // TODO: Spracovať zmenu hesla na serveri
            },
          ),
        );
        break;
      case ProfileMenuOption.changeProfilePicture:
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) => const ChangeProfilePictureBottomSheet(),
        );
        break;
      case ProfileMenuOption.changeAccount:
        // TODO: Spracovať prepnutie účtu
        break;
      case ProfileMenuOption.createNewAccount:
        _handleCreateNewAccount();
        break;
    }
  }

  /// Zobrazí potvrdzovací dialóg pred opustením session a presmerovaním na registráciu.
  Future<void> _handleCreateNewAccount() async {
    final confirmed = await LeaveSessionDialog.show(context);
    if (confirmed == true && mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const RegisterScreen()),
      );
    }
  }

  /// Spracovanie vybranej možnosti z menu viac možností (tri bodky).
  void _handleMoreMenuOption(MoreMenuOption option) {
    switch (option) {
      case MoreMenuOption.theme:
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) => ThemeBottomSheet(
            onColorChanged: (color) {
              // TODO: Prepojiť zmenu farebného motívu s aplikáciou
            },
            onDarkModeChanged: (isDark) {
              // TODO: Prepojiť prepnutie tmavého režimu s aplikáciou
            },
          ),
        );
        break;
      case MoreMenuOption.language:
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) => LanguageBottomSheet(
            onLanguageChanged: (language) {
              // TODO: Prepojiť zmenu jazyka po implementácii lokalizácie
            },
          ),
        );
        break;
      case MoreMenuOption.notifications:
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) => const NotificationsBottomSheet(),
        );
        break;
      case MoreMenuOption.serverStats:
        // Zatiaľ nevykonáva žiadnu akciu
        break;
      case MoreMenuOption.help:
        // Zatiaľ nevykonáva žiadnu akciu
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    debugPaintSizeEnabled = false;
    return Scaffold(
      // Horná lišta (AppBar) s podporou prepínania medzi štandardným zobrazením a vyhľadávaním
      appBar: _isSearching
        ? SearchAppBar(
          controller: _searchController,
          onBack: () {
            setState(() {
              _isSearching = false;
              _searchController.clear();
            });
          },
        )
        : MainAppBar(
          leading: ProfileMenu(
            onOptionSelected: _handleProfileMenuOption,
          ),
          onSearchPressed: () {
            setState(() {
              _isSearching = true;
            });
          },
          moreMenu: MoreMenu(
            onOptionSelected: _handleMoreMenuOption,
          ),
        ),

      // Hlavné telo obrazovky so zoznamom kontaktov
      body: Column(
        //NOTE: crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Nadpis sekcie kontaktov
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 2),
            color: Theme.of(context).colorScheme.primaryFixed,
            child: Text(
              'Kontakty',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimaryFixed,
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          // Zoznam kontaktov (dynamicky filtrovaný)
          Expanded(
            child: ListView.separated(
              itemCount: _filteredContacts.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemBuilder: (context, index) {
                final contact = _filteredContacts[index];
                return ContactTile(
                  contact: contact,
                  onTap: () {},
                );
              },
            ),
          ),
        ],
      ),
      // Spodná navigačná lišta
      bottomNavigationBar: HomeBottomBar(
        onAddContact: () {},
        onRemoveContact: () {},
      ),

      backgroundColor: Theme.of(context).colorScheme.primaryFixed,
    );
  }
}
