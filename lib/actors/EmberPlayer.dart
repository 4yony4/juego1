import 'package:flame/components.dart';

import '../games/EmberQuestGame.dart';

class EmberPlayer extends SpriteAnimationComponent with HasGameRef<EmberQuestGame> {

  EmberPlayer({
    required super.position,
  }) : super(size: Vector2(64,64), anchor: Anchor.center);

  @override
  void onLoad() {
    animation = SpriteAnimation.fromFrameData(
      gameRef.images.fromCache('assets/images/ember.png'),
      SpriteAnimationData.sequenced(
        amount: 4,
        textureSize: Vector2.all(16),
        stepTime: 0.12,
      ),
    );
  }
}