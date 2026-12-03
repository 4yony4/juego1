import 'package:flame/components.dart';
import 'package:flame/parallax.dart';
import 'package:flutter/cupertino.dart';

import '../games/EmberQuestGame.dart';

class Lluvia extends ParallaxComponent<EmberQuestGame> {
  final String imagen;
  final double factorCamara;   // cuánto sigue a la cámara (como en Fondo)
  final double velCaida;       // píxeles/seg hacia abajo
  static const inclinacion = 0.25; // las gotas van hacia abajo-izquierda

  Lluvia({required this.imagen, required this.factorCamara, required this.velCaida});

  final Vector2 _posCamaraAnterior = Vector2.zero();
  bool _primerFrame = true;

  @override
  Future<void> onLoad() async {
    parallax = await gameRef.loadParallax(
      [ParallaxImageData(imagen)],
      baseVelocity: Vector2.zero(),
      repeat: ImageRepeat.repeat,  // se repite en X e Y
      fill: LayerFill.none,        // tamaño original, sin estirar
    );


  }

  @override
  void update(double dt) {

    final cam = gameRef.camera.viewfinder.position;
    if (_primerFrame) { _posCamaraAnterior.setFrom(cam); _primerFrame = false; }
    if (dt > 0) {
      final vxCamara = (cam.x - _posCamaraAnterior.x) / dt * factorCamara;
      parallax!.baseVelocity.setValues(
        vxCamara + velCaida * inclinacion, // deriva horizontal de la caída
        -velCaida,                         // negativo = la imagen baja
      );
    }
    _posCamaraAnterior.setFrom(cam);
    super.update(dt);
  }
}