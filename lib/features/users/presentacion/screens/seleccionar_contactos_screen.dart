import 'package:flutter/material.dart';
import '../widgets/contacto_item_widget.dart';
import '../widgets/buscador_contactos_widget.dart';

class SeleccionarContactosScreen extends StatefulWidget {
  const SeleccionarContactosScreen({super.key});

  @override
  State<SeleccionarContactosScreen> createState() =>
      _SeleccionarContactosScreenState();
}

class _SeleccionarContactosScreenState
    extends State<SeleccionarContactosScreen> {
  final List<Map<String, dynamic>> _contactos = [
    {
      'nombre': 'Juan Pérez',
      'telefono': '+593 99 123 4567',
      'iniciales': 'JP',
      'seleccionado': true
    },
    {
      'nombre': 'María Castillo',
      'telefono': '+593 98 765 4321',
      'iniciales': 'MC',
      'seleccionado': false
    },
    {
      'nombre': 'Ricardo Loja',
      'telefono': '+593 99 999 8888',
      'iniciales': 'RL',
      'seleccionado': true
    },
    {
      'nombre': 'Ana Espinoza',
      'telefono': '+593 97 444 5555',
      'iniciales': 'AE',
      'seleccionado': false
    },
  ];

  @override
  Widget build(BuildContext context) {
    const Color backgroundDark = Color(0xFF121212);
    const Color accentRed = Color(0xFFE53935);

    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Seleccionar Contactos',
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const BuscadorContactosWidget(),

          const Padding(
            padding:
                EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'CONTACTOS DE EMERGENCIA PRIVADOS',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.1,
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _contactos.length,
              itemBuilder: (context, index) {
                final contacto = _contactos[index];

                return ContactoItemWidget(
                  contacto: contacto,
                  onTap: () {
                    setState(() {
                      _contactos[index]['seleccionado'] =
                          !_contactos[index]['seleccionado'];
                    });
                  },
                );
              },
            ),
          ),

          const Padding(
            padding:
                EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            child: Text(
              'Los contactos seleccionados recibirán una alerta silenciosa con tu ubicación en caso de emergencia.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.grey, fontSize: 13),
            ),
          ),

          Padding(
            padding:
                const EdgeInsets.fromLTRB(60, 0, 60, 40),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentRed,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(30),
                  ),
                ),
                icon: const Icon(Icons.person_add,
                    color: Colors.white),
                label: const Text(
                  'Agregar Contacto',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}