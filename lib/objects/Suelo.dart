import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

class Suelo extends RectangleComponent{
  final Vector2 gridPosition;
  final Vector2 vecSize;


  Suelo({
    required this.gridPosition,
    required this.vecSize,
  }) : super(position:gridPosition, size: vecSize){
    renderShape = false;
  }

  @override
  void onLoad() {
    // TODO: implement onLoad
    add(RectangleHitbox(collisionType: CollisionType.passive));
  }
}