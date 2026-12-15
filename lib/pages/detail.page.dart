//KET
import 'package:project_c/domain/propriedade.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:project_c/pages/map_page.dart';

class DetailPage extends StatefulWidget {
  Propriedade propriedade;
  LatLng location;
  Set<Marker> markers;

  DetailPage({super.key, required this.propriedade, required this.location, required this.markers});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

  class _DetailPageState extends State<DetailPage>{
  Propriedade get propriedade => widget.propriedade;

  @override
    Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Stack(
          children: [
            Container(
          height: 400,
          child: GoogleMap(
              markers: widget.markers,
              mapType: MapType.normal,
              initialCameraPosition: CameraPosition(
                target: widget.location,
                zoom: 14,
              ),
            ),
          ),

                Positioned(
                  left: 16,
                  top: 16,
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

          SizedBox(height: 24),
          Column(
            children: [
              Text(propriedade.filme,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w600,
              ),
              ),

              SizedBox(height: 8),
              Text(
                '${propriedade.ano} - ${propriedade.genero}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),

              SizedBox(height: 8),
              Text(
                'Avaliação: ${propriedade.nota} estrelas',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),

              SizedBox(height: 16),
              Text(
                propriedade.sinopse,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),

              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MapPage(),
                    ),
                  );
                },
                child: Text('Ver mapa completo'),
              ),
            ]
          ),
            ],
          ),
        );
      }
  }