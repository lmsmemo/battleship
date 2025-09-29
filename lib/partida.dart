import 'dart:math';
import 'jugador.dart';

enum Estado { creada, iniciada, terminada }


enum DecisorTurno {
  sorteo,      // moneda (aleatorio)
  alfabetico,  // por nombre
  manual,      // lo indica el caller
}

class Partida {
  final Jugador jugador1;
  final Jugador jugador2;

  Estado estado = Estado.creada;

  Jugador? _jugadorActual;
  String? metodoDeInicio;

  final Random _rng;

  Partida(this.jugador1, this.jugador2, {int? seed}) : _rng = Random(seed);

  /// Devuelve el jugador al que le toca. Lanza si no ha iniciado.
  Jugador get jugadorActual {
    final j = _jugadorActual;
    if (j == null) throw StateError('La partida no ha iniciado.');
    return j;
  }

  /// Devuelve el que espera.
  Jugador get jugadorEnEspera =>
      (jugadorActual == jugador1) ? jugador2 : jugador1;

  /// Inicia y decide quién juega primero.
  void iniciar({
    DecisorTurno decisor = DecisorTurno.sorteo,
    Jugador? inicia, // requerido si decisor == manual
  }) {
    if (estado != Estado.creada) {
      throw StateError('La partida ya fue iniciada o terminada.');
    }

    switch (decisor) {
      case DecisorTurno.sorteo:
        _jugadorActual = _rng.nextBool() ? jugador1 : jugador2;
        metodoDeInicio = 'sorteo';
        break;

      case DecisorTurno.alfabetico:
        final a = jugador1.nombre.valor.toLowerCase();
        final b = jugador2.nombre.valor.toLowerCase();
        _jugadorActual = (a.compareTo(b) <= 0) ? jugador1 : jugador2;
        metodoDeInicio = 'alfabético';
        break;

      case DecisorTurno.manual:
        if (inicia == null) {
          throw ArgumentError('Debes indicar quién inicia en modo manual.');
        }
        if (inicia != jugador1 && inicia != jugador2) {
          throw ArgumentError('El jugador que inicia no pertenece a esta partida.');
        }
        _jugadorActual = inicia;
        metodoDeInicio = 'manual';
        break;
    }

    estado = Estado.iniciada;
  }

  /// Cambia el turno.
  void pasarTurno() {
    if (estado != Estado.iniciada) {
      throw StateError('No puedes pasar turno si la partida no está iniciada.');
    }
    _jugadorActual = (_jugadorActual == jugador1) ? jugador2 : jugador1;
  }

  /// Finaliza la partida.
  void terminar() {
    estado = Estado.terminada;
  }
}
