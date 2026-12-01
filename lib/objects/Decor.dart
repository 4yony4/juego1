import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

class Decor extends PolygonComponent{

  // Los puntos van en coordenadas del mapa. No se pasa position:
  // Flame la calcula a partir de los puntos.
  Decor({
    required List<Vector2> puntos,
  }) : super(puntos){
    // Solo sirve para colisionar, el dibujo ya lo pone el mapa.
    renderShape = false;
  }

  @override
  void onLoad() {
    // Se copian los puntos porque el hitbox modifica la lista que recibe.
    add(PolygonHitbox(
      vertices.map((punto) => punto.clone()).toList(),
      collisionType: CollisionType.passive,
    ));
  }
}
