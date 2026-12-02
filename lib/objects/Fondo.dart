

import 'package:flame/components.dart';
import 'package:flame/parallax.dart';

import '../games/EmberQuestGame.dart';

class Fondo extends ParallaxComponent<EmberQuestGame>{
  // Fracción del movimiento de la cámara que sigue cada capa (de lejos a cerca)
  static const velocidades = [0.10, 0.20, 0.35, 0.60];

  final Vector2 _camaraAnterior = Vector2.zero();
  bool _primerFrame = true;

  @override
  Future<void> onLoad() async {
    parallax = await gameRef.loadParallax(
      [
        ParallaxImageData('assets/images/BG/parallax/1_cielo.png'),
        ParallaxImageData('assets/images/BG/parallax/2_montanas.png'),
        ParallaxImageData('assets/images/BG/parallax/3_bosque.png'),
        ParallaxImageData('assets/images/BG/parallax/4_arbustos.png'),
      ],
      baseVelocity: Vector2.zero(),
    );
    for (var i = 0; i < velocidades.length; i++) {
      parallax!.layers[i].velocityMultiplier.setValues(velocidades[i], 0);
    }
  }

  @override
  void update(double dt) {
    // Las capas se mueven según lo que se ha movido la cámara desde el frame anterior
    final camara = gameRef.camera.viewfinder.position;
    if (_primerFrame) {
      _camaraAnterior.setFrom(camara);
      _primerFrame = false;
    }
    if (dt > 0) {
      parallax!.baseVelocity.setValues((camara.x - _camaraAnterior.x) / dt, 0);
    }
    _camaraAnterior.setFrom(camara);
    super.update(dt);
  }

/*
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
 */
}