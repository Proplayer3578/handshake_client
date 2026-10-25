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

/// Formulárový widget pre zadanie používateľského mena a hesla.
class CredentialsField extends StatefulWidget {
  /// Ovládač pre pole používateľského mena.
  final TextEditingController usernameController;

  /// Ovládač pre pole hesla.
  final TextEditingController passwordController;

  /// Voliteľný focus node pre pole používateľského mena.
  final FocusNode? usernameFocus;

  /// Voliteľný focus node pre pole hesla.
  final FocusNode? passwordFocus;

  /// Vytvorí inštanciu [CredentialsField].
  const CredentialsField({
    super.key,
    required this.usernameController,
    required this.passwordController,
    this.usernameFocus,
    this.passwordFocus,
  });

  @override
  State<CredentialsField> createState() => _CredentialsFieldState();
}

class _CredentialsFieldState extends State<CredentialsField> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Pole pre používateľské meno
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: widget.usernameController,
            focusNode: widget.usernameFocus,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Username',
              counterText: '',
            ),
            maxLength: 32,
            onTapOutside: (event) {
              FocusManager.instance.primaryFocus?.unfocus();
            },
          ),
        ),
        // Pole pre heslo
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: widget.passwordController,
            focusNode: widget.passwordFocus,
            obscureText: _obscurePassword,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              labelText: 'Password',
              counterText: '',
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              ),
            ),
            maxLength: 64,
            onTapOutside: (event) {
              FocusManager.instance.primaryFocus?.unfocus();
            },
          ),
        ),
      ],
    );
  }
}
