import 'package:test/test.dart';

// ==== Definiciones mínimas para que los tests funcionen ====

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

  Barco(
    this.tipo, {
    required this.puntoInicial,
    required this.direccion,
  }) {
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

// ==== Helper local para validar bordes (10x10, índices 0..9) ====

bool cabeEnTablero(Barco b, {int tam = 10}) {
  final inicioX = b.puntoInicial.x;
  final inicioY = b.puntoInicial.y;

  final finX = (b.direccion == Direccion.derecha)
      ? inicioX + (b.longitud - 1)
      : inicioX;

  final finY = (b.direccion == Direccion.abajo)
      ? inicioY + (b.longitud - 1)
      : inicioY;

  final dentro =
      inicioX >= 0 && inicioY >= 0 && finX < tam && finY < tam;

  return dentro;
}

// ======================= TESTS ==============================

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
      longitudes.forEach((tipo, longitudEsperada) {
        final barco = Barco(
          tipo,
          puntoInicial: const Punto(0, 0),
          direccion: Direccion.derecha,
        );

        expect(barco.longitud, equals(longitudEsperada));
      });
    });
  });

  group('Flotilla', () {
    test('tiene 5 tipos diferentes de barcos', () {
      final barcosValidos = [
        Barco(TipoBarco.bote,         puntoInicial: const Punto(0, 0), direccion: Direccion.derecha),
        Barco(TipoBarco.lancha,       puntoInicial: const Punto(0, 0), direccion: Direccion.derecha),
        Barco(TipoBarco.submarino,    puntoInicial: const Punto(0, 0), direccion: Direccion.derecha),
        Barco(TipoBarco.crucero,      puntoInicial: const Punto(0, 0), direccion: Direccion.derecha),
        Barco(TipoBarco.portaaviones, puntoInicial: const Punto(0, 0), direccion: Direccion.derecha),
      ];

      final flotilla = Flotilla(barcosValidos);

      expect(flotilla.cantidad, equals(5));

      expect(
        flotilla.tipos,
        containsAll(TipoBarco.values),
      );
    });

    test('lanza FlotillaCantidadExcepcion si no hay 5 barcos', () {
      final barcosInvalidos = [
        Barco(TipoBarco.bote,    puntoInicial: const Punto(0, 0), direccion: Direccion.derecha),
        Barco(TipoBarco.crucero, puntoInicial: const Punto(1, 1), direccion: Direccion.abajo),
      ];

      expect(
        () => Flotilla(barcosInvalidos),
        throwsA(isA<FlotillaCantidadExcepcion>()),
      );
    });
  });

  group('Bordes del tablero (no salirse 10x10)', () {
    // Esquinas

    test('Esquina sup-izq (0,0) portaaviones hacia abajo -> cabe', () {
      final b = Barco(
        TipoBarco.portaaviones,
        puntoInicial: const Punto(0, 0),
        direccion: Direccion.abajo,
      );

      expect(cabeEnTablero(b), isTrue);
    });

    test('Esquina sup-der (0,9) bote hacia derecha -> se sale', () {
      final b = Barco(
        TipoBarco.bote, // len 2
        puntoInicial: const Punto(0, 9),
        direccion: Direccion.derecha,
      );

      expect(cabeEnTablero(b), isFalse);
    });

    test('Esquina inf-izq (9,0) bote hacia abajo -> se sale', () {
      final b = Barco(
        TipoBarco.bote,
        puntoInicial: const Punto(9, 0),
        direccion: Direccion.abajo,
      );

      expect(cabeEnTablero(b), isFalse);
    });

    // Orillas

    test('Orilla derecha (0,6) portaaviones derecha -> se sale', () {
      final b = Barco(
        TipoBarco.portaaviones, // len 5
        puntoInicial: const Punto(0, 6),
        direccion: Direccion.derecha,
      );

      expect(cabeEnTablero(b), isFalse);
    });

    test('Orilla inferior (6,0) portaaviones abajo -> se sale', () {
      final b = Barco(
        TipoBarco.portaaviones,
        puntoInicial: const Punto(6, 0),
        direccion: Direccion.abajo,
      );

      expect(cabeEnTablero(b), isFalse);
    });

    test('Cerca de derecha (0,5) bote derecha -> cabe (0,5)-(0,6)', () {
      final b = Barco(
        TipoBarco.bote,
        puntoInicial: const Punto(0, 5),
        direccion: Direccion.derecha,
      );

      expect(cabeEnTablero(b), isTrue);
    });

    test('Cerca de inferior (7,0) lancha abajo -> cabe (7..9,0)', () {
      final b = Barco(
        TipoBarco.lancha, // len 3
        puntoInicial: const Punto(7, 0),
        direccion: Direccion.abajo,
      );

      expect(cabeEnTablero(b), isTrue);
    });
  });
}
