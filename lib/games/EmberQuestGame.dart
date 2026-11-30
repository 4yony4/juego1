import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame_tiled/flame_tiled.dart';
import 'package:juego1/actors/EmberPlayer.dart';

import '../actors/WaterEnemy.dart';
import '../managers/segment_manager.dart';
import '../objects/GroundBlock.dart';
import '../objects/PlatformBlock.dart';
import '../objects/Star.dart';

class EmberQuestGame extends FlameGame
    with HasKeyboardHandlerComponents,HasCollisionDetection{

  late EmberPlayer emberPlayer;
  double objectSpeed = 0.0;
  late TiledComponent mapa1;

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

    mapa1=await TiledComponent.load(
      'assets/tiles/mapa1.tmx',
      Vector2.all(32),
    );

    camera.viewfinder.anchor = Anchor.topLeft;
    initializeGame();

  }

  @override
  Color backgroundColor() {
    return const Color.fromARGB(255, 173, 223, 247);
  }

  void initializeGame() {
    /*
    // Assume that size.x < 3200
    final segmentsToLoad = (size.x / 640).ceil();
    segmentsToLoad.clamp(0, segments.length);

    for (var i = 0; i <= segmentsToLoad; i++) {
      loadGameSegments(i, (640 * i).toDouble());
    }
    */

    world.add(mapa1);

    emberPlayer = EmberPlayer(
      posInit: Vector2(128, canvasSize.y - 70),
    );
    world.add(emberPlayer);
  }

  void loadGameSegments(int segmentIndex, double xPositionOffset) {
    for (final block in segments[segmentIndex]) {
      switch (block.blockType) {
        case GroundBlock:
          add(GroundBlock(
            gridPosition: block.gridPosition,
            xOffset: xPositionOffset,
          ));
        case PlatformBlock:
          add(PlatformBlock(
            gridPosition: block.gridPosition,
            xOffset: xPositionOffset,
          ));
        case Star:
          world.add(
            Star(
              gridPosition: block.gridPosition,
              xOffset: xPositionOffset,
            ),
          );
        case WaterEnemy:
          world.add(
            WaterEnemy(
              gridPosition: block.gridPosition,
              xOffset: xPositionOffset,
            ),
          );
      }
    }
  }
}