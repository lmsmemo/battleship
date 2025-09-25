import 'package:test/test.dart';

// Definiciones mínimas para que los tests funcionen

enum TipoBarco { bote, lancha, submarino, crucero, portaaviones }

enum Direccion { derecha, abajo }

class Punto {
  final int x;
  final int y;
  const Punto(this.x, this.y);
}

class Barco {
  final TipoBarco tipo;
  final Punto puntoInicial;
  final Direccion direccion;
  late final int longitud;

  Barco(this.tipo, {required this.puntoInicial, required this.direccion}) {
    switch (tipo) {
      case TipoBarco.bote:
        longitud = 2;
        break;
      case TipoBarco.lancha:
      case TipoBarco.submarino:
        longitud = 3;
        break;
      case TipoBarco.crucero:
        longitud = 4;
        break;
      case TipoBarco.portaaviones:
        longitud = 5;
        break;
    }
  }
}

class FlotillaCantidadExcepcion implements Exception {}

class Flotilla {
  final List<Barco> barcos;
  Flotilla(this.barcos) {
    if (barcos.length != 5) {
      throw FlotillaCantidadExcepcion();
    }
  }
  int get cantidad => barcos.length;
  List<TipoBarco> get tipos => barcos.map((b) => b.tipo).toList();
}

void main() {
  group('Barco', () {
    final longitudes = {
      TipoBarco.bote: 2,
      TipoBarco.lancha: 3,
      TipoBarco.submarino: 3,
      TipoBarco.crucero: 4,
      TipoBarco.portaaviones: 5,
    };

    test('cada tipo tiene la longitud correcta', () {
      longitudes.forEach((tipo, longitud) {
        final barco = Barco(
          tipo,
          puntoInicial: const Punto(0, 0),
          direccion: Direccion.derecha,
        );
        expect(barco.longitud, equals(longitud));
      });
    });
  });

  group('Flotilla', () {
    test('tiene 5 tipos diferentes de barcos', () {
      final barcosValidos = TipoBarco.values
          .map((tipo) => Barco(
                tipo,
                puntoInicial: const Punto(0, 0),
                direccion: Direccion.derecha,
              ))
          .toList();

      final flotilla = Flotilla(barcosValidos);

      expect(flotilla.cantidad, equals(5));
      expect(flotilla.tipos, containsAll(TipoBarco.values));
    });

    test('lanza FlotillaCantidadExcepcion si no hay 5 barcos', () {
      final barcosInvalidos = [
        Barco(
          TipoBarco.bote,
          puntoInicial: const Punto(0, 0),
          direccion: Direccion.derecha,
        ),
        Barco(
          TipoBarco.crucero,
          puntoInicial: const Punto(1, 1),
          direccion: Direccion.abajo,
        ),
      ];

      expect(
        () => Flotilla(barcosInvalidos),
        throwsA(isA<FlotillaCantidadExcepcion>()),
      );
    });
  });
}
