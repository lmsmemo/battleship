import 'package:test/test.dart';
import 'package:battleship/flotilla.dart';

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
        expect(Barco(tipo).longitud, equals(longitud));
      });
    });
  });

  group('Flotilla', () {
    test('tiene 5 tipos diferentes de barcos', () {
      final barcosValidos = TipoBarco.values.map((tipo) => Barco(tipo)).toList();
      final flotilla = Flotilla(barcosValidos);

      expect(flotilla.cantidad, equals(5));
      expect(flotilla.tipos, containsAll(TipoBarco.values));
    });

    test('lanza FlotillaCantidadExcepcion si no hay 5 barcos', () {
      final barcosInvalidos = [
        Barco(TipoBarco.bote),
        Barco(TipoBarco.crucero),
      ];

      expect(
        () => Flotilla(barcosInvalidos),
        throwsA(isA<FlotillaCantidadExcepcion>()),
      );
    });
  });
}
