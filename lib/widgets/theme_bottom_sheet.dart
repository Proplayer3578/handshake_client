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

/// Dostupné farebné motívy aplikácie.
enum AppThemeColor {
  blue,
  green,
  red,
}

/// Spodný panel (BottomSheet) pre voľbu farebného motívu a svetlého/tmavého režimu.
class ThemeBottomSheet extends StatefulWidget {
  /// Počiatočná vybraná farba motívu.
  final AppThemeColor initialColor;

  /// Počiatočný stav tmavého režimu.
  final bool initialDarkMode;

  /// Callback pri zmene farby motívu.
  final ValueChanged<AppThemeColor>? onColorChanged;

  /// Callback pri zmene svetlého/tmavého režimu.
  final ValueChanged<bool>? onDarkModeChanged;

  /// Vytvorí inštanciu [ThemeBottomSheet].
  const ThemeBottomSheet({
    super.key,
    this.initialColor = AppThemeColor.blue,
    this.initialDarkMode = false,
    this.onColorChanged,
    this.onDarkModeChanged,
  });

  @override
  State<ThemeBottomSheet> createState() => _ThemeBottomSheetState();
}

class _ThemeBottomSheetState extends State<ThemeBottomSheet> {
  late AppThemeColor _selectedColor;
  late bool _isDarkMode;

  @override
  void initState() {
    super.initState();
    _selectedColor = widget.initialColor;
    _isDarkMode = widget.initialDarkMode;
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
            'Theme',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            'Color',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          RadioGroup<AppThemeColor>(
            groupValue: _selectedColor,
            onChanged: (AppThemeColor? value) {
              if (value != null) {
                setState(() {
                  _selectedColor = value;
                });
                widget.onColorChanged?.call(value);
              }
            },
            child: Column(
              children: const [
                RadioListTile<AppThemeColor>(
                  title: Text('Blue (default)'),
                  value: AppThemeColor.blue,
                  secondary: Icon(Icons.circle, color: Colors.blue),
                ),
                RadioListTile<AppThemeColor>(
                  title: Text('Green'),
                  value: AppThemeColor.green,
                  secondary: Icon(Icons.circle, color: Colors.green),
                ),
                RadioListTile<AppThemeColor>(
                  title: Text('Red'),
                  value: AppThemeColor.red,
                  secondary: Icon(Icons.circle, color: Colors.red),
                ),
              ],
            ),
          ),
          const Divider(height: 24),
          SwitchListTile(
            title: const Text('Dark mode'),
            subtitle: Text(_isDarkMode ? 'Dark theme enabled' : 'Light theme (default)'),
            secondary: Icon(_isDarkMode ? Icons.dark_mode : Icons.light_mode),
            value: _isDarkMode,
            onChanged: (bool value) {
              setState(() {
                _isDarkMode = value;
              });
              widget.onDarkModeChanged?.call(value);
            },
          ),
        ],
      ),
    );
  }
}
