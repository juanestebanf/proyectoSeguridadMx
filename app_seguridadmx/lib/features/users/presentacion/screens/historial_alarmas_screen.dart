import 'package:flutter/material.dart';
import '../widgets/alerta_historial_item.dart';
import 'package:app_seguridadmx/features/users/presentacion/widgets/usuario_bottom_nav_widget.dart';
import 'package:app_seguridadmx/features/users/presentacion/widgets/header_home_widget.dart';

class HistorialAlarmasScreen extends StatefulWidget {
  const HistorialAlarmasScreen({super.key});

  @override
  State<HistorialAlarmasScreen> createState() =>
      _HistorialAlarmasScreenState();
}

class _HistorialAlarmasScreenState extends State<HistorialAlarmasScreen> {

  String filtro = "TODAS";
  String searchText = "";

  final List<Map<String, dynamic>> alertas = [
    {
      "tipo": "ROBO",
      "hora": "10:25 AM",
      "estado": "ATENDIDA",
      "alcance": "PÚBLICA"
    },
    {
      "tipo": "INCENDIO",
      "hora": "09:10 AM",
      "estado": "PENDIENTE",
      "alcance": "PRIVADA"
    }
  ];

  List<Map<String,dynamic>> get alertasFiltradas {

    return alertas.where((alerta) {

      final matchFiltro =
      filtro == "TODAS" ||
          alerta['alcance'] == filtro;

      final matchSearch =
      searchText.isEmpty ||
          alerta['tipo']
              .toString()
              .toLowerCase()
              .contains(searchText.toLowerCase());

      return matchFiltro && matchSearch;

    }).toList();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),

      body: SafeArea(
        child: Column(
          children: [

            /// HEADER
            const HeaderHomeWidget(),

            /// BUSCADOR
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Buscar por tipo...",
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: const Color(0xFF1A1A1A),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (val){
                  setState(() {
                    searchText = val;
                  });
                },
              ),
            ),

            /// FILTROS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [

                  _buildFiltroChip("TODAS"),
                  const SizedBox(width: 10),
                  _buildFiltroChip("PÚBLICA"),
                  const SizedBox(width: 10),
                  _buildFiltroChip("PRIVADA"),

                ],
              ),
            ),

            const SizedBox(height: 10),

            /// LISTA
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: alertasFiltradas.length,
                itemBuilder: (_, index) {

                  return AlertaHistorialItem(
                    alerta: alertasFiltradas[index],
                  );

                },
              ),
            ),

          ],
        ),
      ),

      bottomNavigationBar:
      const UsuarioBottomNavWidget(currentIndex: 2),
    );
  }

  Widget _buildFiltroChip(String label) {
    final bool isSelected = filtro == label;
    const Color accentRed = Color(0xFFE53935);
    const Color cardDark = Color(0xFF1A1A1A);

    return GestureDetector(
      onTap: () {
        setState(() {
          filtro = label;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
       
          color: isSelected ? accentRed : cardDark,
          borderRadius: BorderRadius.circular(25), 
          border: Border.all(
            color: isSelected ? accentRed : Colors.white10,
            width: 1.5,
          ),
          boxShadow: isSelected 
            ? [BoxShadow(color: accentRed.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))]
            : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 13,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}