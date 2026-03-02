import 'package:flutter/material.dart';
import 'package:app_seguridadmx/app/tema/colors_app.dart';

class GestionarContactosScreen extends StatelessWidget {
  const GestionarContactosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF0D0D0D);
    const accentRed = Color(0xFFE53935);
    final List contactos = []; // Simula lista vacía

    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
      backgroundColor: backgroundDark,
      elevation: 0,
      title: const Text(
        "Contactos SOS", 
        style: TextStyle(
          color: ColoresApp.textoBlanco,
          fontWeight: FontWeight.bold
        )
      ),
      iconTheme: const IconThemeData(color: ColoresApp.textoBlanco), 
    ),
      body: contactos.isEmpty 
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.contact_phone_outlined, size: 80, color: accentRed.withOpacity(0.3)),
                const SizedBox(height: 20),
                const Text("No tienes contactos de emergencia", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                  child: Text("Añade contactos de confianza para que reciban tu ubicación en caso de alerta.", 
                    textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 13)),
                ),
              ],
            ),
          )
        : ListView(), // Aquí iría tu lista de contactos con el diseño de tarjetas
      floatingActionButton: FloatingActionButton(
        backgroundColor: accentRed,
        child: const Icon(Icons.person_add),
        onPressed: () {},
      ),
    );
  }
}