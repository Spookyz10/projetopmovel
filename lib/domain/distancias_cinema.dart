import 'package:flutter/foundation.dart';

class DistanciasCinema extends ChangeNotifier {
  static const destino = 'Cinesystem · Partage Arapiraca';

  final List<double> _distancias = [];

  List<double> get distancias => List.unmodifiable(_distancias);

  void registrar(double metros) {
    _distancias.insert(0, metros);
    notifyListeners();
  }

  static String formatar(double metros) {
    if (metros < 1000) return '${metros.round()} m';
    return '${(metros / 1000).toStringAsFixed(2).replaceAll('.', ',')} km';
  }
}
