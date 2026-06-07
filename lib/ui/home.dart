import 'package:flutter/material.dart';

import '../satate/game.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GameState _gameState = GameState();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Número Mágico'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Si el juego ha terminado, mostramos el mensaje final.
              if (_gameState.juegoTerminado) ...[
                Text(
                  _gameState.mensajeFinal,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      _gameState.reiniciar();
                    });
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reiniciar juego'),
                ),
              ]
              else ...[
                const Text(
                  '¿Tu número es?',
                  style: TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 10),
                Text(
                  '${_gameState.numeroActual}',
                  style: TextStyle(
                    fontSize: 80,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Intento: ${_gameState.intentos} / 7',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _gameState.esMenor();
                        });
                      },
                      child: const Text('Es menor'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _gameState.esMayor();
                        });
                      },
                      child: const Text('Es mayor'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () {
                    setState(() {
                      _gameState.esCorrecto();
                    });
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(200, 50),
                  ),
                  child: const Text('¡Correcto!'),
                ),
                const SizedBox(height: 40),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _gameState.reiniciar();
                    });
                  },
                  child: const Text('Reiniciar juego'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}