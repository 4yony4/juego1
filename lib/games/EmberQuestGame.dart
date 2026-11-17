import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:juego1/actors/EmberPlayer.dart';

class EmberQuestGame extends FlameGame {
  EmberQuestGame();

  @override
  Future<void> onLoad() async {
    await images.loadAll([
      'assets/images/block.png',
      'assets/images/ember.png',
      'assets/images/ground.png',
      'assets/images/heart_half.png',
      'assets/images/heart.png',
      'assets/images/star.png',
      'assets/images/water_enemy.png',
    ]);


    camera.viewfinder.anchor = Anchor.topLeft;

    EmberPlayer emberPlayer=EmberPlayer(position: Vector2(50, 100));

    world.add(emberPlayer);

  }
}