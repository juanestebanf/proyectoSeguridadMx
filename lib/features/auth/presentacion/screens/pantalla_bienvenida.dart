//lib\features\auth\presentacion\screens\pantalla_bienvenida.dart
// Pantalla con TODOS los widgets internos
import 'package:flutter/material.dart';
import 'package:app_seguridadmx/features/auth/presentacion/widgets/item_caracteristica.dart';
import 'package:app_seguridadmx/rutas/rutas_app.dart';
/// Pantalla principal
class PantallaBienvenida extends StatelessWidget {
  const PantallaBienvenida({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1B263B), Color(0xFF0D1B2A)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: const [
              _Encabezado(),
              Spacer(),
              _SeccionCaracteristicas(),
              Spacer(flex: 2),
              _BotonesAccion(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Widget Encabezado con logo y título
class _Encabezado extends StatelessWidget {
  const _Encabezado();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.shield, color: Colors.red, size: 32),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Loja Alerta',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Sistema de Solicitud de Emergencias Municipal',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Widget Sección de características
class _SeccionCaracteristicas extends StatelessWidget {
  const _SeccionCaracteristicas();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          ItemCaracteristica(
            icono: Icons.security,
            titulo: 'Seguridad Ciudadana',
            subtitulo: 'Protección integral 24/7',
            color: Colors.red,
          ),
          SizedBox(height: 16),
          ItemCaracteristica(
            icono: Icons.flash_on,
            titulo: 'Solicitud Rápida',
            subtitulo: 'Conexión directa con autoridades',
            color: Colors.orange,
          ),
          SizedBox(height: 16),
          ItemCaracteristica(
            icono: Icons.people,
            titulo: 'Comunidad Protegida',
            subtitulo: 'Red de apoyo municipal solidaria',
            color: Colors.blue,
          ),
        ],
      ),
    );
  }
}

/// Widget Botones de acción
class _BotonesAccion extends StatelessWidget {
  const _BotonesAccion();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed (context, AppRutas.registroUsuario);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Registrarse',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: OutlinedButton(
              onPressed: () {
              Navigator.pushNamed(context, AppRutas.loginUsuario);
},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white, width: 2),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Iniciar sesión',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
