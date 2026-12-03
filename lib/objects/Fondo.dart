

import 'package:flame/components.dart';
import 'package:flame/parallax.dart';

import '../games/EmberQuestGame.dart';

class Fondo extends ParallaxComponent<EmberQuestGame>{
  // Fracción del movimiento de la cámara que sigue cada capa (de lejos a cerca)
  static const velocidades = [0.10, 0.20, 0.35, 0.60];

  final Vector2 _posCamaraAnterior = Vector2(0,0);
  bool _primerFrame = true;

  @override
  Future<void> onLoad() async {
    parallax = await gameRef.loadParallax(
      [
        ParallaxImageData('assets/images/BG/parallax/t1_cielo.png'),
        ParallaxImageData('assets/images/BG/parallax/t2_montanas.png'),
        ParallaxImageData('assets/images/BG/parallax/t3_bosque.png'),
        ParallaxImageData('assets/images/BG/parallax/t4_arbustos.png'),
      ],
      baseVelocity: Vector2(0,0),
    );
    for (var i = 0; i < velocidades.length; i++) {
      parallax!.layers[i].velocityMultiplier.setValues(velocidades[i], 0);
    }
  }

  @override
  void update(double dt) {
    // Las capas se mueven según lo que se ha movido la cámara desde el frame anterior
    final posCamaraActual = gameRef.camera.viewfinder.position;
    if (_primerFrame) {
      _posCamaraAnterior.setFrom(posCamaraActual);
      _primerFrame = false;
    }
    if (dt > 0) {
      parallax!.baseVelocity.setValues((posCamaraActual.x - _posCamaraAnterior.x) / dt, 0);
    }
    _posCamaraAnterior.setFrom(posCamaraActual);
    super.update(dt);
  }

/*

 */
}