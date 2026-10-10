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
import 'package:flutter/rendering.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {

    debugPaintSizeEnabled = false;

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Expanded(
                flex: 2,
                child:Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'server IPv4',
                      counterText: '',
                    ),
                    maxLength: 15,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'port',
                      counterText: '',
                    ),
                    onTapOutside: (event) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    maxLength: 5,
                  ),
                ),
              ),
            ],
          ),
          TextButton(
            onPressed: () {},
            style:
              TextButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
              ),
            child: const Text(
              'Connect',
              style: TextStyle(
                color: Colors.white,
              ),
            )),
        ],
      ),

      backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
    );
  }
}
