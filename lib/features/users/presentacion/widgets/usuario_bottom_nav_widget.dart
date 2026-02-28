import 'package:flutter/material.dart';

class UsuarioBottomNavWidget extends StatelessWidget {
  final int currentIndex;

  const UsuarioBottomNavWidget({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    const Color backgroundDark = Color(0xFF1A1A1A);
    const Color accentRed = Color(0xFFE53935);

    return BottomNavigationBar(
      backgroundColor: backgroundDark,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: accentRed,
      unselectedItemColor: Colors.grey,
      currentIndex: currentIndex,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'INICIO'),
        BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: 'MAPA'),
        BottomNavigationBarItem(icon: Icon(Icons.info_outline), label: 'AYUDA'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'PERFIL'),
      ],
    );
  }
}