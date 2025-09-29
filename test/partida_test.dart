import 'package:test/test.dart';
import 'package:battleship/partida.dart';
import 'package:battleship/jugador.dart';
import 'package:battleship/nombre.dart';

void main() {
  group('Partida', () {
    late Jugador j1;
    late Jugador j2;

    setUp(() {
      j1 = Jugador(Nombre('Alvaro'));
      j2 = Jugador(Nombre('Guillermo'));
    });

    test('Al crearse debe marcarse creada', () {
      final p = Partida(j1, j2);
      expect(p.estado, equals(Estado.creada));
    });

    test('Al iniciar por sorteo cambia a estado iniciada', () {
      final p = Partida(j1, j2, seed: 1);
      p.iniciar();
      expect(p.estado, equals(Estado.iniciada));
      expect([j1, j2], contains(p.jugadorActual));
      expect(p.metodoDeInicio, equals('sorteo'));
    });

    test('Al iniciar por orden alfabético elige el correcto', () {
      final p = Partida(j1, j2);
      p.iniciar(decisor: DecisorTurno.alfabetico);
      expect(p.estado, equals(Estado.iniciada));
      expect(p.jugadorActual, equals(j1)); // "Alvaro" < "Guillermo"
      expect(p.metodoDeInicio, equals('alfabético'));
    });

    test('Al iniciar manual se respeta el jugador indicado', () {
      final p = Partida(j1, j2);
      p.iniciar(decisor: DecisorTurno.manual, inicia: j2);
      expect(p.estado, equals(Estado.iniciada));
      expect(p.jugadorActual, equals(j2));
      expect(p.metodoDeInicio, equals('manual'));
    });

    test('No permite iniciar dos veces', () {
      final p = Partida(j1, j2);
      p.iniciar();
      expect(() => p.iniciar(), throwsA(isA<StateError>()));
    });

    test('Cambio de turno alterna entre jugadores', () {
      final p = Partida(j1, j2, seed: 1);
      p.iniciar(decisor: DecisorTurno.manual, inicia: j1);

      expect(p.jugadorActual, equals(j1));

      p.pasarTurno();
      expect(p.jugadorActual, equals(j2));

      p.pasarTurno();
      expect(p.jugadorActual, equals(j1));
    });

    test('No permite pasar turno si no ha iniciado', () {
      final p = Partida(j1, j2);
      expect(() => p.pasarTurno(), throwsA(isA<StateError>()));
    });

    test('Al terminar, estado pasa a terminada', () {
      final p = Partida(j1, j2);
      p.iniciar();
      p.terminar();
      expect(p.estado, equals(Estado.terminada));
    });
  });
}
