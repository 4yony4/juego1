import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/experimental.dart';
import 'package:flame/game.dart';
import 'package:flame_tiled/flame_tiled.dart';
import 'package:juego1/actors/EmberPlayer.dart';
import 'package:juego1/objects/FondoV1.dart';
import 'package:juego1/objects/Hud.dart';
import 'package:juego1/objects/Lluvia.dart';
import 'package:juego1/objects/Suelo.dart';

import '../actors/WaterEnemy.dart';
import '../managers/segment_manager.dart';
import '../objects/Decor.dart';
import '../objects/Fondo.dart';
import '../objects/GroundBlock.dart';
import '../objects/PlatformBlock.dart';
import '../objects/Star.dart';

class EmberQuestGame extends FlameGame
    with HasKeyboardHandlerComponents,HasCollisionDetection{

  late EmberPlayer emberPlayer;
  late Vector2 vecPosicionInicialEmber;
  double objectSpeed = 0.0;
  late TiledComponent mapa1;
  int starsCollected = 0;
  int health = 3;
  bool blGameStarted=false;
  late Lluvia _lluvia1,_lluvia2;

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
      Vector2.all(128),
    );

    camera.viewfinder.anchor = Anchor.center;
    //camera.backdrop.add(Fondo());
    camera.backdrop.add(Fondo());

    _lluvia1=Lluvia(
        imagen: 'assets/images/BG/parallax/lluvia_lejos.png',
        factorCamara: 0.3,
        velCaida: 350);

    _lluvia2=Lluvia(
        imagen: 'assets/images/BG/parallax/lluvia_cerca.png',
        factorCamara: 0.8, velCaida: 900);

    camera.viewport.add(Hud());

    initializeGame();
    camera.follow(emberPlayer);

    camera.setBounds(
      Rectangle.fromLTWH(0, 0, mapa1.width, mapa1.height),
      considerViewport: true,                     // no mostrar nada fuera del mapa
    );
  }

  void start(){
    blGameStarted=true;
    camera.backdrop.add(_lluvia1);
    camera.viewport.add(_lluvia2);
  }

  void reset() {
    starsCollected = 0;
    health = 3;
    emberPlayer.position=vecPosicionInicialEmber;
    world.add(emberPlayer);
    start();
  }

  void gameOver(){
    overlays.add('GameOver');
    emberPlayer.removeFromParent();
    _lluvia1.removeFromParent();
    _lluvia2.removeFromParent();
  }

  /*@override
  Color backgroundColor() {
    return const Color.fromARGB(255, 173, 223, 247);
  }*/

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
    addActors();
    addSuelosColisiones();
    addDecorsColisiones();


  }



  void addDecorsColisiones(){
    ObjectGroup decor=mapa1.tileMap.getLayer<ObjectGroup>("Decor")!;
    for(TiledObject object in decor.objects){
      //print("---->>>>> "+object.x.toString()+"   "+object.y.toString());
      if(object.isPolygon){
        List<Vector2> puntos=[];
        for(final punto in object.polygon){
          //print("---->>>>>!!!! "+punto.x.toString()+"   "+punto.y.toString());
          // En Tiled cada punto es relativo a la posicion del objeto
          puntos.add(Vector2(object.x+punto.x, object.y+punto.y));
        }
        world.add(Decor(puntos: puntos));
      }
    }
  }

  void addSuelosColisiones(){
    ObjectGroup suelos=mapa1.tileMap.getLayer<ObjectGroup>("Suelos")!;
    for(TiledObject object in suelos.objects){
      Vector2 gridPosition=Vector2(object.x, object.y);
      Vector2 vecSize=Vector2(object.width, object.height);
      world.add(Suelo(gridPosition: gridPosition, vecSize: vecSize));
    }
  }

  void addActors(){
    ObjectGroup actors=mapa1.tileMap.getLayer<ObjectGroup>("Actors")!;
    for(TiledObject object in actors.objects){

      if(object.name=="emberPos"){
        vecPosicionInicialEmber=Vector2(object.x, object.y);
        emberPlayer = EmberPlayer(
          posInit: vecPosicionInicialEmber,
        );
        world.add(emberPlayer);
      }

      if(object.name=="waterEnemy"){
        //print("--->>>>> "+object.name+" "+object.x.toString()+" "+object.y.toString());
        WaterEnemy we=WaterEnemy(
          gridPosition: Vector2(object.x, object.y),
          xOffset: 0,
        );
        world.add(we);
      }
    }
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