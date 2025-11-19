import 'package:flutter/material.dart';
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Lógica para editar perfil (aquí solo es un ejemplo)
            Navigator.pop(context);
          },
          child: const Text('Volver al inicio'),
        ),
      ),
    );
  }
}