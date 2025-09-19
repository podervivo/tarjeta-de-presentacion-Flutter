import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 51, 50, 50),
        body: const SafeArea(
          child: Center(
            child: TarjetaPersonal(),
          ),
        ),
      ),
    );
  }
}

class TarjetaPersonal extends StatelessWidget {
  const TarjetaPersonal({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const CircleAvatar(
          radius: 60,
          backgroundImage: AssetImage('assets/banner.png'), // poné una foto tuya en assets
        ),
        const SizedBox(height: 15),
        const Text(
          'Emiliano Garello',
          style: TextStyle(
            fontFamily: 'Pacifico',
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Text(
          'Desarrollador Flutter',
          style: TextStyle(
            fontSize: 18,
            color: Colors.white70,
            letterSpacing: 2.5,
          ),
        ),
        const SizedBox(height: 20),
        const Divider(
          thickness: 1,
          indent: 40,
          endIndent: 40,
          color: Colors.white54,
        ),
        Card(
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 25),
          child: ListTile(
            leading: const Icon(Icons.shape_line, color: Colors.blueGrey),
            title: const Text('https://linkedin.com/in/emilianogarello.com'),
          ),
        ),
        Card(
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 25),
          child: ListTile(
            leading: const Icon(Icons.email, color: Colors.blueGrey),
            title: const Text('emiliano.garello@gmail.com'),
          ),
        ),
      ],
    );
  }
}
