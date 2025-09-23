enum TipoBarco { bote, lancha, submarino, crucero, portaaviones }

class Barco {
  final TipoBarco tipo;

  Barco(this.tipo);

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
}

class Flotilla {
  final List<Barco> barcos;

  Flotilla(this.barcos) {
    if (barcos.length != 5) {
      throw FlotillaCantidadExcepcion();
    }
  }

  int get cantidad => barcos.length;

  Set<TipoBarco> get tipos => barcos.map((b) => b.tipo).toSet();
}

class FlotillaCantidadExcepcion extends Error {}
