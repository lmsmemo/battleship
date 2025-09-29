//FLOTILLA.DART
/// Tipos de barco clásicos del juego.
enum TipoBarco { bote, lancha, submarino, crucero, portaaviones }

/// Dirección/orientación en el tablero.
enum Direccion { arriba, abajo, izquierda, derecha }

/// Punto del tablero (fila, columna).
class Punto {
  final int fila;
  final int columna;

  const Punto(this.fila, this.columna);

  /// Retorna un nuevo punto desplazado.
  Punto desplazar(int df, int dc) => Punto(fila + df, columna + dc);

  @override
  String toString() => '($fila,$columna)';

  @override
  bool operator ==(Object other) =>
      other is Punto && other.fila == fila && other.columna == columna;

  @override
  int get hashCode => Object.hash(fila, columna);
}

/// Representa un barco con tipo, punto inicial y dirección.
class Barco {
  final TipoBarco tipo;
  final Punto puntoInicial;
  final Direccion direccion;

  Barco(
    this.tipo, {
    required this.puntoInicial,
    required this.direccion,
  });

  /// Longitud según el tipo.
  int get longitud {
    switch (tipo) {
      case TipoBarco.bote:
        return 2;
      case TipoBarco.lancha:
      case TipoBarco.submarino:
        return 3;
      case TipoBarco.crucero:
        return 4;
      case TipoBarco.portaaviones:
        return 5;
    }
  }

  /// Casillas que ocupa el barco partiendo de [puntoInicial] en [direccion].
  List<Punto> get posiciones {
    final paso = switch (direccion) {
      Direccion.arriba => const Punto(-1, 0),
      Direccion.abajo => const Punto(1, 0),
      Direccion.izquierda => const Punto(0, -1),
      Direccion.derecha => const Punto(0, 1),
    };

    final coords = <Punto>[];
    for (var i = 0; i < longitud; i++) {
      coords.add(puntoInicial.desplazar(paso.fila * i, paso.columna * i));
    }
    return coords;
  }

  @override
  String toString() =>
      'Barco(tipo: $tipo, inicio: $puntoInicial, dir: $direccion, len: $longitud)';
}

/// Conjunto de barcos de un jugador.
/// Por ahora valida sólo que haya exactamente 5.
class Flotilla {
  final List<Barco> barcos;

  Flotilla(this.barcos) {
    if (barcos.length != 5) {
      throw FlotillaCantidadExcepcion();
    }
  }

  int get cantidad => barcos.length;

  /// Tipos presentes en la flotilla.
  Set<TipoBarco> get tipos => barcos.map((b) => b.tipo).toSet();
}

/// Se lanza si la flotilla no tiene exactamente 5 barcos.
class FlotillaCantidadExcepcion extends Error {}
