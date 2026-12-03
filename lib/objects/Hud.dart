import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../games/EmberQuestGame.dart';
import 'HeartHealthComponent.dart';

class Hud extends PositionComponent with HasGameRef<EmberQuestGame> {
  Hud({
    super.position,
    super.size,
    super.scale,
    super.angle,
    super.anchor,
    super.children,
    super.priority = 5,
  });

  late TextComponent _scoreTextComponent;

  @override
  Future<void> onLoad() async {

    //PARTE DERECHA DEL HUB INICIO
    _scoreTextComponent = TextComponent(
      text: '${gameRef.starsCollected}',
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 32,
          color: Color.fromRGBO(10, 10, 10, 1),
        ),
      ),
      anchor: Anchor.center,
      position: Vector2(gameRef.size.x - 60, 20),
    );
    add(_scoreTextComponent);

    final starSprite = await gameRef.loadSprite('assets/images/star.png');
    add(
      SpriteComponent(
        sprite: starSprite,
        position: Vector2(gameRef.size.x - 100, 20),
        size: Vector2.all(32),
        anchor: Anchor.center,
      ),
    );
    //PARTE DERECHA DEL HUB FIN

    //PARTE IZQUIERDA DEL HUB INICIO
    for (var i = 1; i <= gameRef.health; i++) {
      final positionX = 50 * i;
      add(
        HeartHealthComponent(
          heartNumber: i,
          position: Vector2(positionX.toDouble(), 20),
          size: Vector2.all(45),
        ),
      );
    }
    //PARTE IZQUIERDA DEL HUB FIN
  }

  @override
  void update(double dt) {
    _scoreTextComponent.text = '${gameRef.starsCollected}';
  }
}