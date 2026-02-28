import 'package:flutter/material.dart';
import 'package:app_seguridadmx/app/tema/colors_app.dart';
import '../widgets/opcion_alarma_card.dart';

class SeleccionarAlarmaScreen extends StatefulWidget {
  const SeleccionarAlarmaScreen({super.key});

  @override
  State<SeleccionarAlarmaScreen> createState() =>
      _SeleccionarAlarmaScreenState();
}

class _SeleccionarAlarmaScreenState extends State<SeleccionarAlarmaScreen> {
  String _tipoSeleccionado = 'publica';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColoresApp.fondoOscuro,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios,
              color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Seleccionar Alarma',
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  /// Etiqueta superior
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius:
                          BorderRadius.circular(20),
                      border: Border.all(
                          color:
                              Colors.red.withOpacity(0.3)),
                    ),
                    child: const Text(
                      'EMERGENCIA LOJA',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    '¿Qué tipo de emergencia desea reportar?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Seleccione el alcance de la alerta para recibir asistencia inmediata.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white54,
                        fontSize: 14),
                  ),

                  const SizedBox(height: 32),

                  /// ALARMA PÚBLICA
                  OpcionAlarmaCard(
                    id: 'publica',
                    titulo: 'Alarma Pública',
                    descripcion:
                        'Notifica a usuarios en un radio de 40m y a las autoridades locales automáticamente.',
                    icono: Icons.report_problem,
                    colorBase: Colors.red,
                    estaSeleccionada:
                        _tipoSeleccionado == 'publica',
                    onTap: () =>
                        setState(() => _tipoSeleccionado = 'publica'),
                  ),

                  const SizedBox(height: 20),

                  /// ALARMA PRIVADA
                  OpcionAlarmaCard(
                    id: 'privada',
                    titulo: 'Alarma Privada',
                    descripcion:
                        'Notifica únicamente a tus contactos de confianza.',
                    icono: Icons.lock,
                    colorBase: Colors.blue,
                    estaSeleccionada:
                        _tipoSeleccionado == 'privada',
                    onTap: () =>
                        setState(() => _tipoSeleccionado = 'privada'),
                  ),
                ],
              ),
            ),
          ),

          /// Botón inferior
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Aquí irá la lógica real
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      ColoresApp.rojoPrincipal,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(
                  Icons.notifications_active,
                  color: Colors.white,
                ),
                label: const Text(
                  'Confirmar Alarma',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}