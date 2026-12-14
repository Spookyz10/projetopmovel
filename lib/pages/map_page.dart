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
    final Completer<GoogleMapController> _controller = Completer<
        GoogleMapController>();

    //camera da posição inicial
    static const CameraPosition _kGooglePlex = CameraPosition(
        target: LatLng(-9.73975, -36.643605),
        zoom: 13.5,
    );

    static const CameraPosition _kIfal = CameraPosition(
      target: LatLng(-9.7453, -36.63161),
      zoom: 14.4746,
    );

    static const CameraPosition _kCinema = CameraPosition(
      bearing: 192.8334901395799,
      target: LatLng(-9.7342, -36.6556),
      tilt: 59.440717697143555,
      zoom: 14.4746,
    );

    //Os marcadores
    late final Set<Marker> _markers = {
      Marker(
        markerId: MarkerId('ifal'),
        position: LatLng(-9.7453, -36.63161),
        infoWindow: InfoWindow(
          title: 'IFAL - Campus Arapiraca',
        ),
      ),
      Marker(
        markerId: MarkerId('cinema'),
        position: LatLng(-9.7342, -36.6556),
        infoWindow: InfoWindow(
          title: 'Cinesystem - Partage Arapiraca',
          snippet: 'Distância do IFAL: ${(distancia / 1000).toStringAsFixed(2)} km',
        ),
      ),
    };

    //Calculo de distancia dos marcadores
    late final double distancia = Geolocator.distanceBetween(
      -9.7453, //latitude ifal
      -36.63161, //longitude ifal
      -9.7342, //latitude cinema
      -36.6556, //longitude cinema
    );

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: Stack(
          children: [
            GoogleMap(
             mapType: MapType.hybrid,
             markers: _markers,
             initialCameraPosition: _kGooglePlex,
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
         icon: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
            size: 32,
           ),
          ),
        ),
       ],
      ),

        floatingActionButton: FloatingActionButton.extended(
          onPressed: _goToTheCinema,
          label: const Text('Ir para o Cinema'),
          icon: const Icon(Icons.movie),
        ),
      );
    }

    Future<void> _goToTheCinema() async {
      final GoogleMapController controller = await _controller.future;
      await controller.animateCamera(
          CameraUpdate.newCameraPosition(_kCinema));
    }
}