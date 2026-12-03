import 'package:flame/components.dart';

import '../games/EmberQuestGame.dart';

class Fondov1 extends SpriteComponent with HasGameRef<EmberQuestGame>{


  @override
  Future<void> onLoad() async {
    sprite = Sprite(await gameRef.images.load('assets/images/BG/BG.png'));
    size = gameRef.size;            // ocupa toda la pantalla
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    this.size = size;               // se adapta si cambia el tamaño de la ventana
  }
}