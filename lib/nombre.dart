class Nombre {
  late String valor;

  Nombre(String texto) {
    //  Tamaño permitido
    if (texto.length < Limite_Minimo) {
      throw LongitudMinimaExcepcion();
    }
    if (texto.length > Limite_Maximo) {
      throw LongitudMaximaExcepcion();
    }

    // Solo caracteres del alfabeto permitido
    if (!contieneSoloPermitidos(texto)) {
      throw CaracterNoPermitidoExcepcion();
    }

    // El primer símbolo no puede ser numérico
    if (!primerSimboloValido(texto)) {
      throw CaracterNoPermitidoExcepcion();
    }

    valor = texto;
  }

  bool primerSimboloValido(String s) {
    final inicio = s[0];
    return !DIGITOS.contains(inicio);
  }

  bool contieneSoloPermitidos(String s) {
    final permitidos = Letras_Permitidas.split('').toSet();
    final actuales = s.split('').toSet();
    return actuales.difference(permitidos).isEmpty;
  }
}

// Conjuntos/base con nombres distintos
const Limite_Minimo = 5;
const Limite_Maximo = 15;

const DIGITOS = {
  '0','1','2','3','4','5','6','7','8','9',
};


const Letras_Permitidas =
    'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
    'abcdefghijklmnopqrstuvwxyz'
    'ñÑáéíóúÁÉÍÓÚ';

// Excepciones
class LongitudMinimaExcepcion extends Error {}
class LongitudMaximaExcepcion extends Error {}
class CaracterNoPermitidoExcepcion extends Error {}
