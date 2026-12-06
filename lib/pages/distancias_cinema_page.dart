import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../domain/distancias_cinema.dart';

class DistanciasCinemaPage extends StatelessWidget {
  const DistanciasCinemaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final distancias = context.watch<DistanciasCinema>().distancias;

    return Scaffold(
      appBar: AppBar(title: const Text('Distâncias registradas')),
      body: distancias.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'Use sua localização na Home para registrar uma distância.',
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: distancias.length,
              itemBuilder: (context, index) => ListTile(
                leading: const Icon(Icons.place_outlined),
                title: const Text(DistanciasCinema.destino),
                subtitle: Text(
                  '${DistanciasCinema.formatar(distancias[index])} em linha reta',
                ),
              ),
            ),
    );
  }
}
