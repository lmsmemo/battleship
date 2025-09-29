//tablero.dart
import 'package:battleship/flotilla.dart';

class FueraDeTableroExcepcion implements Exception {}
class SolapamientoExcepcion implements Exception {}

enum ResultadoDisparo { agua, tocado, hundido, repetido }

class Tablero {
  static const int tamano = 10;

  // celdas ocupadas "f,c"
  final Set<String> _ocupadas = <String>{};
  // mapa barco -> celdas aún vivas
  final Map<Barco, Set<String>> _celdasPorBarco = <Barco, Set<String>>{};
  // disparos realizados
  final Set<String> _disparos = <String>{};

  /// Coloca un barco usando sus posiciones (derivadas de puntoInicial+dirección).
  void colocarBarco(Barco barco) {
    final coords = <String>{};

    for (final p in barco.posiciones) {
      final f = p.fila;
      final c = p.columna;

      if (!_enRango(f, c)) {
        throw FueraDeTableroExcepcion();
      }

      final key = _key(f, c);
      if (_ocupadas.contains(key)) {
        throw SolapamientoExcepcion();
      }
      coords.add(key);
    }

    _ocupadas.addAll(coords);
    _celdasPorBarco[barco] = coords;
  }

  ResultadoDisparo disparar(int fila, int col) {
    if (!_enRango(fila, col)) {
      throw FueraDeTableroExcepcion();
    }
    final key = _key(fila, col);

    // ¿disparo repetido?
    if (!_disparos.add(key)) {
      return ResultadoDisparo.repetido;
    }

    // ¿impacta algún barco?
    for (final entry in _celdasPorBarco.entries) {
      final celdas = entry.value;
      if (celdas.remove(key)) {
        return celdas.isEmpty ? ResultadoDisparo.hundido
                              : ResultadoDisparo.tocado;
      }
    }
    return ResultadoDisparo.agua;
  }

  bool _enRango(int f, int c) => f >= 0 && f < tamano && c >= 0 && c < tamano;
  String _key(int f, int c) => '$f,$c';
}
