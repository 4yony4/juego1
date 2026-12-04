import 'package:flutter/material.dart';

import '../games/EmberQuestGame.dart';

class MainMenu extends StatelessWidget {
  // Reference to parent game.
  final EmberQuestGame game;

  const MainMenu({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    const blackTextColor = Color.fromRGBO(0, 0, 0, 1.0);
    const whiteTextColor = Color.fromRGBO(255, 255, 255, 1.0);

    return Material(
      color: Colors.transparent,

      child: SafeArea(
        child: Center(
          // scaleDown: en pantallas pequeñas el menú se reduce en vez de desbordarse
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              // ancho fijo para que el texto se reparta en líneas;
              // sin alto fijo: la caja mide lo que su contenido
              width: 320,
              decoration: const BoxDecoration(
                color: blackTextColor,
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Ember Quest',
                    style: TextStyle(color: whiteTextColor, fontSize: 24),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: 200,
                    height: 75,
                    child: ElevatedButton(
                      onPressed: () {
                        game.overlays.remove('MainMenu');
                        game.start();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: whiteTextColor,
                      ),
                      child: const Text(
                        'Play',
                        style: TextStyle(fontSize: 40.0, color: blackTextColor),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    '''Use WASD or Arrow Keys for movement.
Space bar to jump.
Collect as many stars as you can and avoid enemies!''',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: whiteTextColor, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
