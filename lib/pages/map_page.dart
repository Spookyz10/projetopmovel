//KET
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => MapSampleState();
}

class MapSampleState extends State<MapPage> {
  //Os marcadores
  late Set<Marker> _markers = {};
  final Completer<GoogleMapController> _controller = Completer<GoogleMapController>();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  loadData() async {
    // Obter posicao atual
    Position postition = await _determinePosition();
    LatLng myPosition = LatLng(postition.latitude, postition.longitude);

    //Calculo de distancia entre as posicoes
    late final double distancia = Geolocator.distanceBetween(
      postition.latitude,
      postition.longitude,
      -9.7342, //latitude cinema
      -36.6556, //longitude cinema
    );

    await Future.delayed(Duration(seconds: 2));

    // Atualizar os markers
    setState(() {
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
            snippet: 'Distância: ${(distancia / 1000).toStringAsFixed(2)} km',
          ),
        ),
      };
    });


    // Mover a camera
    _goToMyPosition(myPosition);
  }

  //camera da posição inicial
  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(-9.651357, -35.733859),
    zoom: 13.5,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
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

  Future<void> _goToMyPosition(LatLng newPosition) async {
    final GoogleMapController controller = await _controller.future;
    await controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: newPosition, zoom: 13.5),
      ),
    );
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }

    return await Geolocator.getCurrentPosition();
  }
}
