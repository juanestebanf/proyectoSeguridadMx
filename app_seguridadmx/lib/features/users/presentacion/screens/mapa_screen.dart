import 'package:flutter/material.dart';
import 'package:app_seguridadmx/features/users/presentacion/widgets/usuario_bottom_nav_widget.dart';
import '../widgets/map_controls_widget.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../widgets/header_home_widget.dart';

class MapaScreen extends StatefulWidget {
  final String? tipoEmergencia;
  final String? alcance;

  const MapaScreen({
    super.key,
    this.tipoEmergencia,
    this.alcance,
  });

  @override
  State<MapaScreen> createState() => _MapaScreenState();
}

class _MapaScreenState extends State<MapaScreen> {
  bool alertaActiva = true; // para probar visual
  bool puedeCancelar = true;
  String tiempoFormateado = "00:00";

  // ✅ Usar las props del widget directamente (SIN late)
  String get tipoEmergencia => widget.tipoEmergencia ?? "Desconocido";
  bool get esPublica => widget.alcance == 'publica';

  @override
  void initState() {
    super.initState();
    // La alerta ya está activa por defecto para probar
  }

  void activarAlerta() {
    setState(() {
      alertaActiva = true;
    });
  }

  void cancelarAlerta() {
    setState(() {
      alertaActiva = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 1️⃣ MAPA (fondo)
          Positioned.fill(
            child: GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: LatLng(-4.0079, -79.2042),
                zoom: 16,
              ),
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
            ),
          ),

          /// 2️⃣ HEADER (arriba correctamente posicionado)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              color: const Color(0xFF121212), // fondo oscuro real
              child: const SafeArea(
                child: HeaderHomeWidget(),
              ),
            ),
          ),

          /// 3️⃣ CARD DE ALERTA (abajo)
          if (alertaActiva)
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: AlertaActivaCard(
                tipo: tipoEmergencia,  // ✅ Getter que usa widget.tipoEmergencia
                alcance: esPublica ? "Pública" : "Privada",  // ✅ Getter que usa widget.alcance
                tiempo: tiempoFormateado,
                puedeCancelar: puedeCancelar,
                onCancelar: cancelarAlerta,
              ),
            ),
        ],
      ),
      bottomNavigationBar: const UsuarioBottomNavWidget(currentIndex: 1),
      floatingActionButton: alertaActiva
          ? null
          : FloatingActionButton(
              backgroundColor: Colors.red,
              onPressed: activarAlerta,
              child: const Icon(Icons.warning),
            ),
    );
  }
}

// AlertaActivaCard (sin cambios)
class AlertaActivaCard extends StatelessWidget {
  final String tipo;
  final String alcance;
  final String tiempo;
  final bool puedeCancelar;
  final VoidCallback onCancelar;

  const AlertaActivaCard({
    super.key,
    required this.tipo,
    required this.alcance,
    required this.tiempo,
    required this.puedeCancelar,
    required this.onCancelar,
  });

  String getTextoAlerta() {
    switch (tipo.toLowerCase()) {
      case 'robo':
        return "Robo / Asalto";
      case 'incendio':
        return "Incendio";
      case 'violencia':
        return "Violencia";
      case 'emergencia médica':
        return "Emergencia Médica";
      case 'sospechoso':
        return "Sospechoso";
      default:
        return tipo; // ✅ Muestra el tipo real recibido
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            getTextoAlerta(),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Alcance: $alcance • Tiempo: $tiempo',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 12),
          if (puedeCancelar)
            ElevatedButton(
              onPressed: onCancelar,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.red,
              ),
              child: const Text("Cancelar Alerta"),
            ),
        ],
      ),
    );
  }
}
