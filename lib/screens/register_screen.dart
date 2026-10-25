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
import 'package:handshake_client/widgets/credentials_field.dart';
import 'package:handshake_client/widgets/main_appbar.dart';
import 'package:handshake_client/widgets/server_info_input.dart';

/// Obrazovka registrácie a pripojenia k serveru.
///
/// Rozvrhnutie obrazovky:
/// 1. Hore: Priestor pre logo aplikácie.
/// 2. Horná/stredná časť: vytvorenie používateľského mena a hesla.
/// 3. Dolná/stredná časť: zadanie IP adresy a portu servera s tlačidlom na pripojenie.
/// V pravom dolnom rohu sa nachádza [FloatingActionButton.extended] pre skenovanie QR kódu.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _ipController = TextEditingController();
  final TextEditingController _portController = TextEditingController();

  final FocusNode _usernameFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _ipFocus = FocusNode();
  final FocusNode _portFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _usernameFocus.addListener(_onFocusChange);
    _passwordFocus.addListener(_onFocusChange);
    _ipFocus.addListener(_onFocusChange);
    _portFocus.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    setState(() {});
  }

  @override
  void dispose() {
    _usernameFocus.removeListener(_onFocusChange);
    _passwordFocus.removeListener(_onFocusChange);
    _ipFocus.removeListener(_onFocusChange);
    _portFocus.removeListener(_onFocusChange);
    _usernameFocus.dispose();
    _passwordFocus.dispose();
    _ipFocus.dispose();
    _portFocus.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _ipController.dispose();
    _portController.dispose();
    super.dispose();
  }

  bool get _isFieldFocused =>
      _usernameFocus.hasFocus ||
      _passwordFocus.hasFocus ||
      _ipFocus.hasFocus ||
      _portFocus.hasFocus;

  @override
  Widget build(BuildContext context) {
    final bool isKeyboardVisible = MediaQuery.viewInsetsOf(context).bottom > 0;
    final bool hideFab = _isFieldFocused || isKeyboardVisible;

    return Scaffold(
      appBar: MainAppBar(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: IntrinsicHeight(
                child: Column(
                  children: [

                    // Miesto pre logo (hore)
                    SizedBox(
                      width: 150,
                      height: 200,
                      child: Icon(
                        Icons.handshake_outlined,
                        size: 150,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),

                    // Prvá časť - Vytvorenie mena a hesla
                    CredentialsField(
                      usernameController: _usernameController,
                      passwordController: _passwordController,
                      usernameFocus: _usernameFocus,
                      passwordFocus: _passwordFocus,
                    ),

                    // Druhá časť - Zadávanie IP adresy a portu servera
                    ServerInfoInput(
                      ipController: _ipController,
                      portController: _portController,
                      ipFocus: _ipFocus,
                      portFocus: _portFocus,
                    ),

                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                      ),
                      child: Text(
                        'Connect',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ),
                    ),

                    const Spacer(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      backgroundColor: Theme.of(context).colorScheme.primaryFixed,

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: hideFab
          ? null
          : FloatingActionButton.extended(
              onPressed: () {
                // TODO: Implementovať skenovanie QR kódu
              },
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text('Scan QR code'),
            ),
    );
  }
}
