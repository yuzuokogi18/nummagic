class GameState {
  int minimo = 1;
  int maximo = 100;
  int numeroActual = 50;
  int intentos = 1;
  bool juegoTerminado = false;
  String mensajeFinal = '';

  GameState() {
    reiniciar();
  }

  void reiniciar() {
    minimo = 1;
    maximo = 100;
    numeroActual = (minimo + maximo) ~/ 2;
    intentos = 1;
    juegoTerminado = false;
    mensajeFinal = '';
  }

  void esMayor() {
    if (intentos < 7 && !juegoTerminado) {
      minimo = numeroActual + 1;
      _calcularSiguiente();
    } else {
      _finalizarJuego(false);
    }
  }

  void esMenor() {
    if (intentos < 7 && !juegoTerminado) {
      maximo = numeroActual - 1;
      _calcularSiguiente();
    } else {
      _finalizarJuego(false);
    }
  }

  void esCorrecto() {
    _finalizarJuego(true);
  }

  void _calcularSiguiente() {
    if (minimo > maximo) {
      _finalizarJuego(false);
      return;
    }

    numeroActual = (minimo + maximo) ~/ 2;
    intentos++;

    if (intentos > 7) {
      _finalizarJuego(false);
    }
  }

  void _finalizarJuego(bool acertado) {
    juegoTerminado = true;
    if (acertado) {
      mensajeFinal = '¡Lo logré en $intentos intentos!';
    } else {
      mensajeFinal = 'Juego terminado. No pude adivinar en 7 intentos.';
    }
  }
}