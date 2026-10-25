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

/// Dostupné jazyky aplikácie.
enum AppLanguage {
  english,
  slovak,
}

/// Spodný panel (BottomSheet) pre voľbu jazyka aplikácie.
class LanguageBottomSheet extends StatefulWidget {
  /// Počiatočný vybraný jazyk.
  final AppLanguage initialLanguage;

  /// Callback pri zmene jazyka.
  final ValueChanged<AppLanguage>? onLanguageChanged;

  /// Vytvorí inštanciu [LanguageBottomSheet].
  const LanguageBottomSheet({
    super.key,
    this.initialLanguage = AppLanguage.english,
    this.onLanguageChanged,
  });

  @override
  State<LanguageBottomSheet> createState() => _LanguageBottomSheetState();
}

class _LanguageBottomSheetState extends State<LanguageBottomSheet> {
  late AppLanguage _selectedLanguage;

  @override
  void initState() {
    super.initState();
    _selectedLanguage = widget.initialLanguage;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Text(
            'Language',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          RadioGroup<AppLanguage>(
            groupValue: _selectedLanguage,
            onChanged: (AppLanguage? value) {
              if (value != null) {
                setState(() {
                  _selectedLanguage = value;
                });
                widget.onLanguageChanged?.call(value);
              }
            },
            child: Column(
              children: const [
                RadioListTile<AppLanguage>(
                  title: Text('English (default)'),
                  value: AppLanguage.english,
                  secondary: Icon(Icons.language),
                ),
                RadioListTile<AppLanguage>(
                  title: Text('Slovenčina'),
                  value: AppLanguage.slovak,
                  secondary: Icon(Icons.language),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
