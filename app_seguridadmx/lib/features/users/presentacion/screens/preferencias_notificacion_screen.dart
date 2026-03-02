import 'package:flutter/material.dart';
import 'package:app_seguridadmx/app/tema/colors_app.dart';

class PreferenciasNotificacionScreen extends StatelessWidget {
  const PreferenciasNotificacionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF0D0D0D);

    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
      backgroundColor: backgroundDark,
      elevation: 0,
      title: const Text(
        "Notificaciones", 
        style: TextStyle(
          color: ColoresApp.textoBlanco, 
          fontWeight: FontWeight.bold
        )
      ),
      iconTheme: const IconThemeData(color: ColoresApp.textoBlanco),
    ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          _buildOptionGroup("ALERTAS CRÍTICAS", [
            _notifItem("Sonido de Pánico", "Emitir sonido fuerte incluso en modo silencio", true),
            _notifItem("Vibración Continua", "Vibrar hasta que se confirme la recepción", true),
          ]),
          const SizedBox(height: 20),
          _buildOptionGroup("PRIVACIDAD", [
            _notifItem("Ubicación Automática", "Compartir coordenadas al activar alerta", true),
            _notifItem("Alertas Públicas", "Notificar a usuarios cercanos sobre tu emergencia", false),
          ]),
        ],
      ),
    );
  }

  Widget _buildOptionGroup(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10, bottom: 10),
          child: Text(title, style: const TextStyle(color: Color(0xFFE53935), fontSize: 11, fontWeight: FontWeight.bold)),
        ),
        Container(
          decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(20)),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _notifItem(String t, String s, bool v) {
    return SwitchListTile(
      activeColor: const Color(0xFFE53935),
      title: Text(t, style: const TextStyle(color: Colors.white, fontSize: 15)),
      subtitle: Text(s, style: const TextStyle(color: Colors.grey, fontSize: 11)),
      value: v,
      onChanged: (val) {},
    );
  }
}