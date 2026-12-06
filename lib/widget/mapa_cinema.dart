import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../domain/distancias_cinema.dart';
import '../pages/distancias_cinema_page.dart';

class MapaCinema extends StatefulWidget {
  const MapaCinema({super.key});

  @override
  State<MapaCinema> createState() => _MapaCinemaState();
}

class _MapaCinemaState extends State<MapaCinema> {
  static const _cinema = LatLng(-9.7342, -36.6556);

  GoogleMapController? _mapa;
  LatLng? _localizacao;
  double? _distancia;
  bool _buscando = false;
  String? _erro;

  Future<void> _localizar() async {
    setState(() {
      _buscando = true;
      _erro = null;
    });

    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        _mostrarErro('Ative a localização do celular e tente novamente.');
        return;
      }

      var permissao = await Geolocator.checkPermission();
      if (!mounted) return;
      if (permissao == LocationPermission.denied) {
        permissao = await Geolocator.requestPermission();
      }
      if (!mounted) return;
      if (permissao == LocationPermission.deniedForever) {
        _mostrarErro('Permita a localização nas configurações do aplicativo.');
        return;
      }
      if (permissao == LocationPermission.denied) {
        _mostrarErro(
          'Autorize o acesso à localização para calcular a distância.',
        );
        return;
      }

      final posicao = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 20),
        ),
      );
      if (!mounted) return;

      final localizacao = LatLng(posicao.latitude, posicao.longitude);
      final distancia = Geolocator.distanceBetween(
        localizacao.latitude,
        localizacao.longitude,
        _cinema.latitude,
        _cinema.longitude,
      );
      setState(() {
        _localizacao = localizacao;
        _distancia = distancia;
      });
      context.read<DistanciasCinema>().registrar(distancia);
    } catch (_) {
      _mostrarErro('Não foi possível obter sua localização. Tente novamente.');
    } finally {
      if (mounted) setState(() => _buscando = false);
    }

    final localizacao = _localizacao;
    if (mounted && _erro == null && localizacao != null) {
      await _enquadrar(localizacao);
    }
  }

  void _mostrarErro(String mensagem) {
    if (mounted) setState(() => _erro = mensagem);
  }

  Future<void> _enquadrar(LatLng localizacao) async {
    final oeste = math.min(localizacao.longitude, _cinema.longitude);
    final leste = math.max(localizacao.longitude, _cinema.longitude);
    final cruzouAntimeridiano = leste - oeste > 180;
    final camera = _distancia! < 50
        ? CameraUpdate.newLatLngZoom(_cinema, 17)
        : CameraUpdate.newLatLngBounds(
            LatLngBounds(
              southwest: LatLng(
                math.min(localizacao.latitude, _cinema.latitude),
                cruzouAntimeridiano ? leste : oeste,
              ),
              northeast: LatLng(
                math.max(localizacao.latitude, _cinema.latitude),
                cruzouAntimeridiano ? oeste : leste,
              ),
            ),
            48,
          );
    try {
      await _mapa?.animateCamera(camera);
    } catch (_) {
      // Os marcadores continuam disponíveis se o mapa for fechado ou ainda
      // estiver montando a visualização nativa.
    }
  }

  void _abrirDistancias() {
    final distancias = context.read<DistanciasCinema>();
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider.value(
          value: distancias,
          child: const DistanciasCinemaPage(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizacao = _localizacao;
    final distancia = _distancia;
    final suportaMapa =
        !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(DistanciasCinema.destino),
          if (suportaMapa) ...[
            const SizedBox(height: 8),
            SizedBox(
              height: 280,
              child: GoogleMap(
                initialCameraPosition: const CameraPosition(
                  target: _cinema,
                  zoom: 14,
                ),
                onMapCreated: (controller) {
                  _mapa = controller;
                  final posicao = _localizacao;
                  if (posicao != null) _enquadrar(posicao);
                },
                mapToolbarEnabled: false,
                markers: {
                  Marker(
                    markerId: const MarkerId('cinema'),
                    position: _cinema,
                    infoWindow: InfoWindow(
                      title: DistanciasCinema.destino,
                      snippet: distancia == null
                          ? 'Use sua localização para medir a distância'
                          : '${DistanciasCinema.formatar(distancia)} em linha reta',
                    ),
                  ),
                  if (localizacao != null)
                    Marker(
                      markerId: const MarkerId('usuario'),
                      position: localizacao,
                      icon: BitmapDescriptor.defaultMarkerWithHue(
                        BitmapDescriptor.hueAzure,
                      ),
                      infoWindow: const InfoWindow(title: 'Sua localização'),
                    ),
                },
              ),
            ),
            if (distancia != null)
              Text('${DistanciasCinema.formatar(distancia)} em linha reta'),
            if (_erro case final mensagem?) Text(mensagem),
            FilledButton.icon(
              onPressed: _buscando ? null : _localizar,
              icon: const Icon(Icons.my_location),
              label: Text(
                _buscando ? 'Buscando localização…' : 'Usar minha localização',
              ),
            ),
          ] else
            const Text('Abra o app no Android para usar o mapa.'),
          TextButton(
            onPressed: _abrirDistancias,
            child: const Text('Ver distâncias registradas'),
          ),
        ],
      ),
    );
  }
}
