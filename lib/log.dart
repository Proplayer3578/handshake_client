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

import 'package:logger/logger.dart';
import 'package:path_provider/path_provider.dart';

/// Singleton trieda poskytujúca globálny prístup k logovacej funkcionalite.
///
/// Umožňuje centralizované zaznamenávanie logov s podporou výstupu do súboru
/// aj konzoly. Používa knižnicu `logger` pre formátovanie a správu logov.
class Log {
  static final Log _singleton = Log._internal();

  factory Log() {
    return _singleton;
  }

  Log._internal();

  late final Logger logger;

  Future<void> init() async {
    final directory = await getApplicationSupportDirectory();
    logger = Logger(
      output: MultiOutput([
        AdvancedFileOutput(path: directory.path),
        ConsoleOutput(),
      ]),
      printer: PrettyPrinter(
        printEmojis: false,
        noBoxingByDefault: true,
        methodCount: 0,
        levelColors: {
          Level.fatal: AnsiColor.fg(196),
          Level.error: AnsiColor.fg(196),
          Level.warning: AnsiColor.fg(226),
          Level.info: AnsiColor.fg(46),
          Level.debug: AnsiColor.fg(27),
          Level.trace: AnsiColor.fg(51),
        },
      ),
    );
  }
}
