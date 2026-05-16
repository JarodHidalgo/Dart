import 'dart:io';
import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MiCursoFlutterApp());
}

/// 1. ESTRUCTURA DE LA APLICACIÓN
/// Este es el widget raíz de la aplicación (Sin Estado / StatelessWidget).
/// Configura el diseño base de Material Design.
class MiCursoFlutterApp extends StatelessWidget {
  const MiCursoFlutterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi Primer Curso de Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const PantallaPrincipal(),
    );
  }
}

/// 2. REUTILIZACIÓN DE WIDGETS Y ÁRBOL DE WIDGETS
/// Pantalla principal que organiza el árbol de widgets visuales.
class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Curso Gratis de Flutter'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        // Organizamos verticalmente los componentes de la pantalla
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '¡Bienvenido al Curso!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Aprende a organizar tu árbol de widgets y a crear apps eficientes en menos de 2 horas.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            
            // 3. INTERACCIÓN Y CAMBIO DE ESTADO
            // Insertamos el componente interactivo con estado
            const CardContador(),
            
            const SizedBox(height: 20),
            const Text(
              'Temario del Curso:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            
            // 4. LISTAS EN FLUTTER
            // Usamos Expanded para que la lista ocupe el espacio restante sin errores de desbordamiento
            Expanded(
              child: ListaTemario(),
            ),
          ],
        ),
      ),
    );
  }
}

/// 3. WIDGET CON ESTADO (StatefulWidget)
/// Este componente mantiene un estado interno (un contador) que cambia con la interacción del usuario.
class CardContador extends StatefulWidget {
  const CardContador({super.key});

  @override
  State<CardContador> createState() => _CardContadorState();
}

class _CardContadorState extends State<CardContador> {
  int _clickCount = 0; // El estado que va a cambiar

  void _incrementarContador() {
    // setState le avisa a Flutter que debe redibujar este widget con el nuevo valor
    setState(() {
      _clickCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue.shade50,
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Prueba la interacción:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('Has presionado el botón $_clickCount veces'),
              ],
            ),
            ElevatedButton(
              onPressed: _incrementarContador,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent, foregroundColor: Colors.white),
              child: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}

/// 4. TRABAJAR CON LISTAS (ListView) Y NAVEGACIÓN
/// Widget separado para mantener el código limpio, ordenado y reutilizable.
class ListaTemario extends StatelessWidget {
  ListaTemario({super.key});

  // Datos simulados para rellenar la lista basándonos en tu descripción
  final List<String> temas = [
    '¿Qué es Flutter y cuándo usarlo?',
    'Instalar SDK (Android Studio, VS Code)',
    'Estructura de una aplicación de Flutter',
    '¿Qué es un Widget?',
    'StateLessWidget vs StateFullWidget',
    'Listas en Flutter',
    'Organizar árbol de widgets y reutilizarlos',
    'Crear un APK para compartir tu aplicación',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: temas.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 4),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blueAccent,
              textColor: Colors.white,
              child: Text('${index + 1}'),
            ),
            title: Text(temas[index]),
            trailing: const Icon(Icons.chevron_right, color: Colors.blueAccent),
            // 5. NAVEGACIÓN BÁSICA
            onTap: () {
              // Navegamos a una pantalla de detalle simulada al tocar un elemento
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PantallaDetalleTema(tema: temas[index]),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

/// 5. PANTALLA DE DETALLE (Navegación destino)
class PantallaDetalleTema extends StatelessWidget {
  final String tema;

  const PantallaDetalleTema({super.key, required this.tema});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Tema'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.book, size: 80, color: Colors.blueAccent),
              const SizedBox(height: 20),
              Text(
                tema,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              const Text(
                'En esta sección del curso en video analizaremos a fondo este concepto de manera didáctica y rápida.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Volver al Temario'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}