import 'package:flutter/material.dart';

class AlertaHistorialItem extends StatelessWidget {
  final Map<String, dynamic> alerta;

  const AlertaHistorialItem({
    super.key,
    required this.alerta,
  });

  bool get isPublica => alerta['alcance'] == 'PÚBLICA';
  bool get isAtendida => alerta['estado'] == 'ATENDIDA';

  @override
  Widget build(BuildContext context) {

    final Color colorEstado =
        isAtendida ? Colors.green : Colors.grey;

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [

          /// Icono estado
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colorEstado.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isAtendida ? Icons.check_circle : Icons.cancel,
              color: colorEstado,
            ),
          ),

          const SizedBox(width: 15),

          /// Información principal
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// Badges + Hora
                Row(
                  children: [
                    _buildBadge(alerta['alcance']),
                    const SizedBox(width: 10),
                    Text(
                      alerta['hora'],
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                /// Tipo de alerta
                Text(
                  alerta['tipo'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 4),

                /// Estado
                Text(
                  alerta['estado'],
                  style: TextStyle(
                    color: colorEstado,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          /// Botón mapa
          CircleAvatar(
            backgroundColor: Colors.white.withOpacity(0.05),
            child: const Icon(
              Icons.map_outlined,
              color: Colors.redAccent,
            ),
          )
        ],
      ),
    );
  }

  /// Badge público / privado
  Widget _buildBadge(String texto) {

    final bool isPublica = texto == 'PÚBLICA';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: isPublica
            ? Colors.red.withOpacity(0.2)
            : Colors.grey.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        texto,
        style: TextStyle(
          color: isPublica ? Colors.redAccent : Colors.grey,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}