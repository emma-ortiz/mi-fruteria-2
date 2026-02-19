import 'package:google_fonts/google_fonts.dart';

import 'package:flutter/material.dart';
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const PerfilScreenNueva(),
    );
  }
}

class PerfilScreenNueva extends StatelessWidget {
  const PerfilScreenNueva({super.key});

  // --- Paleta de Colores Solicitada ---
  final Color colorCafeFuerte = const Color(0xFF4E342E); // Café intenso para iconos
  final Color colorMagenta = const Color(0xFFC2185B); // Rosa casi magenta para bordes y botón cerrar
  final Color colorVerdeLima = const Color(0xFF9E9D24); // Verde lima para botones de editar y guardar
  final Color colorTextoOlivo = const Color(0xFF558B2F); // Un verde para el título principal
  final Color colorGrisIconoGrande = const Color(0xFF9E9E9E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // --- Header ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // INSTRUCCIÓN: Tipografía de Google para "Olivos Verdes"
                  Text(
                    'Olivos Verdes',
                    style: GoogleFonts.lora(
                      textStyle: TextStyle(
                        color: colorTextoOlivo,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.person, color: colorCafeFuerte, size: 28),
                      const SizedBox(width: 15), // Espacio entre iconos
                      Icon(Icons.menu, color: colorCafeFuerte, size: 28),
                    ],
                  )
                ],
              ),

              const SizedBox(height: 20),

              // --- Título Perfil ---
              Text(
                'Perfil',
                style: TextStyle(
                  color: colorVerdeLima,
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 25),

              // --- Foto de Perfil Grande y botón editar ---
              Stack(
                alignment: Alignment.topCenter,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Column(
                      children: [
                        Icon(Icons.person, size: 110, color: colorGrisIconoGrande),
                        const SizedBox(height: 10),
                        const Text(
                          'Fransisco',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: colorVerdeLima,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Editar',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  )
                ],
              ),

              const SizedBox(height: 25),

              // --- Recuadro de Información ---
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  border: Border.all(color: colorMagenta, width: 3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Nombre: Francisco Nuñez', style: TextStyle(fontSize: 18)),
                    SizedBox(height: 12),
                    Text('Dirección: Calle Falsa 5121', style: TextStyle(fontSize: 18)),
                    SizedBox(height: 12),
                    Text('Total de pedidos: 1', style: TextStyle(fontSize: 18)),
                  ],
                ),
              ),

              // --- Botón Editar Inferior ---
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorVerdeLima,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text('Editar', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // --- Botones Finales ---
              SizedBox(
                width: 220,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorVerdeLima,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Guardar',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: 220,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorMagenta,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Cerrar Sesión',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
