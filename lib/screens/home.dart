import 'package:flutter/material.dart';
import '../pages/game_mode_select_page.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // FUNCIÓN: navega a la página de selección de modo
  void _navigateToGameMode() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const GameModeSelectPage()),
    );
  }

  // ----- WIDGETS SEPARADOS -----

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      title: Text(widget.title),
    );
  }

  Widget _buildTitle() {
    return const Text(
      'Titulo',
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildButton() {
    return ElevatedButton(
      onPressed: _navigateToGameMode,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      ),
      child: const Text('Jugar'),
    );
  }

  Widget _buildContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildTitle(),
        const SizedBox(height: 20),
        _buildButton(),
      ],
    );
  }

  Widget _buildBody() {
    return Center(child: _buildContent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: _buildBody(),
    );
  }
}
