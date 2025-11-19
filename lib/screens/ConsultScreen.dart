import 'package:flutter/material.dart';

class ConsultScreen extends StatelessWidget {
  const ConsultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consulta Médica'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selecciona una especialidad médica',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            // Dropdown para elegir la especialidad
            DropdownButton<String>(
              hint: const Text('Seleccionar especialidad'),
              items: <String>['Cardiología', 'Pediatría', 'Dermatología', 'Oftalmología', 'Odontología']
                  .map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {},
            ),
            const SizedBox(height: 20),
            const Text(
              'Selecciona un médico',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            // Dropdown para elegir el médico
            DropdownButton<String>(
              hint: const Text('Seleccionar médico'),
              items: <String>['Dr. Juan Pérez', 'Dra. Ana Gómez', 'Dr. Carlos López', 'Dra. María Rodríguez']
                  .map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {},
            ),
            const SizedBox(height: 20),
            const Text(
              'Selecciona la hora de la consulta',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            // Dropdown para elegir la hora
            DropdownButton<String>(
              hint: const Text('Seleccionar hora'),
              items: <String>['9:00 AM', '10:00 AM', '11:00 AM', '2:00 PM', '3:00 PM']
                  .map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {},
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Lógica para iniciar la consulta (aquí solo es un ejemplo)
                  // Por ahora, solo navega al inicio
                  Navigator.pop(context);
                },
                child: const Text('Iniciar Consulta'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green, // Color de fondo
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
