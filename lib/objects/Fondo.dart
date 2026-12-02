import 'package:flame/components.dart';

class Fondo extends SpriteComponent with HasGameRef {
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