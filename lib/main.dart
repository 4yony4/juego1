import 'package:flame/camera.dart';
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import 'games/EmberQuestGame.dart';

void main() {
  runApp(
    const GameWidget<EmberQuestGame>.managed(
      gameFactory: EmberQuestGame.new,
    ),
  );
}