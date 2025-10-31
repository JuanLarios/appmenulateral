import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: const EdgeInsets.only(top: 5.0, left: 5.0, right: 5.0),
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.yellow,
                image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage('images/header2.jpg'),
                ),
              ),
              child: Text(
                "Opciones",
                style: TextStyle(
                  color: Color.fromARGB(255, 26, 170, 50),
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            ListTile(
              title: const Text('Inicio'),
              leading: const Icon(Icons.home),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Principal()),
                );
              },
            ),

            ListTile(
              title: const Text('Cátalogos'),
              leading: const Icon(Icons.business_sharp),
              onTap: () {
                print("Abrir Catálogos");
              },
            ),

            ListTile(
              title: const Text('Consultas'),
              leading: const Icon(Icons.medication_liquid),
              onTap: () {
                print("Abrir Consultas");
              },
            ),

            ListTile(
              title: const Text('Configuración'),
              leading: const Icon(Icons.settings),
              onTap: () {
                print("Abrir Configuración");
              },
            ),

            ListTile(
              title: const Text('Cerrar Sesión'),
              leading: const Icon(Icons.logout),
              onTap: () {
                print("Cerrar sesión");
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: const Text('Menú Lateral (Drawer)'),
      ),
      body: const Center(
        child: Text('Hello World'),
      ),
    );
  }
}

class Principal extends StatelessWidget {
  const Principal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla Principal'),
      ),
      body: const Center(
        child: Text('Bienvenido a la pantalla principal'),
      ),
    );
  }
}