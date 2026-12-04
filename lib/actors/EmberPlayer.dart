import 'dart:ui';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:juego1/actors/WaterEnemy.dart';
import 'package:juego1/objects/Decor.dart';
import 'package:juego1/objects/Suelo.dart';

import '../games/EmberQuestGame.dart';
import '../objects/GroundBlock.dart';
import '../objects/PlatformBlock.dart';

class EmberPlayer extends SpriteAnimationComponent
    with HasGameRef<EmberQuestGame>,KeyboardHandler,CollisionCallbacks {

  int horizontalDirection = 0;
  final Vector2 velocity = Vector2.zero();
  final double moveSpeed = 200;

  final double gravity = 15;
  final double jumpSpeed = 600;
  final double terminalVelocity = 150;

  final Vector2 fromAbove = Vector2(0, -1);
  bool isOnGround = false;

  bool hasJumped = false;
  bool hitByEnemy=false;

  Vector2 vecPosicionInicial=Vector2(0, 0);


  EmberPlayer({
    required Vector2 posInit,
  }) : super(size: Vector2(64,64), anchor: Anchor.center){
    vecPosicionInicial=posInit;
    super.position=posInit;
  }

  @override
  void onLoad() {

    animation = SpriteAnimation.fromFrameData(
      gameRef.images.fromCache('assets/images/ember.png'),
      SpriteAnimationData.sequenced(
        amount: 4,
        textureSize: Vector2(16,16),
        stepTime: 0.12,
      ),
    );
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    // TODO: implement update
    velocity.x = horizontalDirection * moveSpeed;


    if (horizontalDirection < 0 && scale.x > 0) {
      flipHorizontally();
    } else if (horizontalDirection > 0 && scale.x < 0) {
      flipHorizontally();
    }

    // Apply basic gravity
    velocity.y += gravity;

    // Determine if ember has jumped
    if (hasJumped) {
      velocity.y = -jumpSpeed;
      hasJumped = false;
    }

    velocity.y = velocity.y.clamp(-jumpSpeed, terminalVelocity);

    position += velocity * dt;
    super.update(dt);
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    if(!gameRef.blGameStarted)return false;
    horizontalDirection = 0;
    horizontalDirection += (keysPressed.contains(LogicalKeyboardKey.keyA) ||
        keysPressed.contains(LogicalKeyboardKey.arrowLeft))
        ? -1
        : 0;
    horizontalDirection += (keysPressed.contains(LogicalKeyboardKey.keyD) ||
        keysPressed.contains(LogicalKeyboardKey.arrowRight))
        ? 1
        : 0;

    hasJumped = keysPressed.contains(LogicalKeyboardKey.space);

    return true;
  }

  @override
  void onCollision(List<Vector2> intersectionPoints, PositionComponent other) {
    if (other is GroundBlock || other is PlatformBlock || other is Suelo || other is Decor) {
      if (intersectionPoints.length == 2) {
        //print("HEY HEY HEY!!!");
        // Calculate the collision normal and separation distance.
        final mid = (intersectionPoints.elementAt(0) +
            intersectionPoints.elementAt(1)) / 2;

        final collisionNormal = absoluteCenter - mid;
        final separationDistance = (size.x / 2) - collisionNormal.length;
        collisionNormal.normalize();

        // If collision normal is almost upwards,
        // ember must be on ground.
        if (fromAbove.dot(collisionNormal) > 0.9) {
          isOnGround = true;
        }

        // Resolve collision by moving ember along
        // collision normal by separation distance.
        position += collisionNormal.scaled(separationDistance);
      }
    }

    if(other is WaterEnemy){
      hit();
    }

    super.onCollision(intersectionPoints, other);
  }

  // This method runs an opacity effect on ember
  // to make it blink.
  void hit() {
    if (!hitByEnemy) {
      gameRef.health--;
      if(gameRef.health==0){
        gameRef.gameOver();
      }
      hitByEnemy = true;
      add(
        OpacityEffect.fadeOut(
          EffectController(
            alternate: true,
            duration: 0.1,
            repeatCount: 5,
          ),
        )..onComplete = () {
          hitByEnemy = false;
        },
      );
    }

  }



}