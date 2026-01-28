import 'package:flutter/material.dart';
import 'multiplayer_placeholder_page.dart';
import 'local_placeholder_page.dart';

class GameModeSelectPage extends StatelessWidget {
  const GameModeSelectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            // Sección Multijugador (izquierda)
            Expanded(
              child: _ModeSection(
                title: 'Multijugador',
                subtitle: 'Juega con otros',
                icon: Icons.group,
                backgroundColor: Colors.green,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const MultiplayerPlaceholderPage(),
                    ),
                  );
                },
              ),
            ),
            // Sección Local (derecha)
            Expanded(
              child: _ModeSection(
                title: 'Local',
                subtitle: 'Juega solo',
                icon: Icons.person,
                backgroundColor: Colors.blue,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const LocalPlaceholderPage(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModeSection extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color backgroundColor;
  final VoidCallback onTap;

  const _ModeSection({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.backgroundColor,
    required this.onTap,
  });

  @override
  State<_ModeSection> createState() => _ModeSectionState();
}

class _ModeSectionState extends State<_ModeSection> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        child: AnimatedSlide(
          offset: Offset(0, _isHovered ? -0.05 : 0),
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          child: InkWell(
            onTap: widget.onTap,
            splashColor: Colors.white24,
            highlightColor: Colors.white12,
            child: Container(
              color: widget.backgroundColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    widget.icon,
                    size: 80,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
