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
import 'package:handshake_client/database_connector.dart';
import 'package:handshake_client/log.dart';
import 'package:handshake_client/screens/home_screen.dart';
import 'package:handshake_client/screens/register_screen.dart';

/*
TODO PRE DAO VRSTVU:
1. - vytvoriť DatabaseConnector (init, openDatabase?, runChangeSets) --> MAREK
NOTE:2. - vytvoriť AbstractDao --> MAREK
NOTE: 3. - vytvoriť AbstractFindParams --> MAREK
4. - vytvoriť ChangeSet --> LUKÁŠ
*/

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // inicializácia loggera
  await Log().init();

  // inicializácia databázy
  await DatabaseConnector().init();
  /*
  TestEntityIdGenerator.run();
  TestDaoLayer.runAll();
*/
  // spustenie UI apky
  Log().logger.i("Starting UI...");
  runApp(const Handshake());
}

const isRegistered = true; //NOTE: dočasná hodnota

class Handshake extends StatelessWidget {
  const Handshake({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: isRegistered ? HomeScreen() : RegisterScreen(),
      //ColorPalettePreview(),
      //isRegistered ? HomeScreen() : RegisterScreen(),
      debugShowCheckedModeBanner: false,
      //debugShowMaterialGrid: true,
    );
  }
}