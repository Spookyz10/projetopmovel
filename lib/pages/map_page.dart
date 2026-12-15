//KET
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart'; //mapa, marcadores, coordenadas, camera.
import 'package:geolocator/geolocator.dart'; //obter localização do dispositivo e calcular a distancia.

class MapPage extends StatefulWidget { //classe pai
  const MapPage({super.key});

  @override
  State<MapPage> createState() => MapSampleState();
}

class MapSampleState extends State<MapPage> {
  //Os marcadores
  late Set<Marker> _markers = {}; //late pq ela será inicializade antes de ser utilizada, logo após diz que teremos um conjunto de marcadores que n serão repetidos.
  final Completer<GoogleMapController> _controller = Completer<GoogleMapController>(); //o googlemapcontroller, controle o mapa dps de criado, a camera, dar zoom, etc
  //final pq ele só recebe o valor uma vez

  @override
  void initState() {
    super.initState(); //chama a implementação orginal da classe pai
    loadData(); //começa a buscar a localização e a preparar os marcadores.
  }

  loadData() async { //async pq pode demorar pegar a localização e calcular ela.
    // Obter posicao atual
    Position postition = await _determinePosition(); //determina a posição do dispositivo.
    LatLng myPosition = LatLng(postition.latitude, postition.longitude); //pega essas duas informações do position, q é lat e long, e dizemos que ele é MyPosition e precisamos criar esses dois, pq o googlemaps espera
    // receber as coordenadas em lat e longe, alem do calculo da distancia.

    //Calculo de distancia entre as posicoes
    late final double distancia = Geolocator.distanceBetween( //late pq ela vai ser inicializada antes de receber um valor e final pq só vai receber um valor.
      postition.latitude, //distancebetween recebe quatro valores, calculando a distancia do dispositivo para o cinema
      postition.longitude,
      -9.7342, //latitude cinema
      -36.6556, //longitude cinema
    );

    await Future.delayed(Duration(seconds: 2));

    // Atualizar os markers
    setState(() { //set pq ele avisa que algo mudou e precisa atualizar a tela
      _markers = {
        Marker(
          markerId: MarkerId('1'),
          position: myPosition,
          infoWindow: InfoWindow(title: 'Você está aqui!'),
        ),
        Marker(
          markerId: MarkerId('cinema'),
          position: LatLng(-9.7342, -36.6556),
          infoWindow: InfoWindow(
            title: 'Cinesystem - Partage Arapiraca',
            snippet: 'Distância: ${(distancia / 1000).toStringAsFixed(2)} km', //2, indica quntas casas decimais queremos q exiba
          ),
        ),
      };
    });


    // Mover a camera para a minha posição
    _goToMyPosition(myPosition);
  }

  //camera da posição inicial
  static const CameraPosition _initialPosition = CameraPosition( //static - pertence a classe, const - é constante
    target: LatLng(-9.651357, -35.733859),
    zoom: 13.5,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack( //elemento em cima do outro
        children: [
          GoogleMap(
            mapType: MapType.hybrid,
            markers: _markers,
            initialCameraPosition: _initialPosition,
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
          ),

          Positioned(
            left: 16,
            top: 40,
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back_ios, color: Colors.white, size: 32),
            ),
          ),
        ],
      ),
    );
  }

    //configurações para a camera se movimentar para MyPosition
  Future<void> _goToMyPosition(LatLng newPosition) async { //algo que estará disponivel no futuro
    final GoogleMapController controller = await _controller.future; //"espere ate q o controlador do mapa esteja pronto"
    await controller.animateCamera( //animate movimenta a camera de forma animada
      CameraUpdate.newCameraPosition(
        CameraPosition(target: newPosition, zoom: 13.5),
      ),
    );
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled; //verifica se a loc do cell esta ligada
    LocationPermission permission; //verifica se o app tem permissao para acessa-la

    serviceEnabled = await Geolocator.isLocationServiceEnabled(); //verifica se a localização do dispositivo esta ativada
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission(); //verifica se o app ja tem acesso a loc
    if (permission == LocationPermission.denied) {  //verifica se a permissao foi negada ou n
      permission = await Geolocator.requestPermission(); //solicita a autorização do usuario
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) { //pergunta dnv e pergunta "forever", vai negar pra sempre?
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }

    return await Geolocator.getCurrentPosition(); //se esta tudo ok, ele finalmente obtem a localização atual do dispositivo
  }
}
