import 'package:flutter/material.dart';

class GameModePage extends StatelessWidget {
  const GameModePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Seleccionar Modo'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Elige cómo jugar',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () {
                // Aquí puedes navegar a la página de multijugador
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Modo Multijugador')),
                );
              },
              icon: const Icon(Icons.people),
              label: const Text('Multijugador'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                backgroundColor: Colors.green,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                // Aquí puedes navegar a la página de juego local
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Modo Local')),
                );
              },
              icon: const Icon(Icons.person),
              label: const Text('Local'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                backgroundColor: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
