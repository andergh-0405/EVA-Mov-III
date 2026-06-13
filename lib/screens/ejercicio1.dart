import 'package:flutter/material.dart';

class Ejercicio1 extends StatelessWidget {
  const Ejercicio1({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: informacion(),
    );
  }
}

class informacion extends StatelessWidget {
  const informacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
        title:Text("Ejercicio 1",),
        actions: [
          IconButton(
            onPressed: () => perfil(context),
            icon: const Icon(Icons.account_box),
            iconSize: 40,
          )
        ],
      ),
      
    );
  }
}

void perfil(context) {
  showDialog(
    context: context,
    builder: (context) => const AlertDialog(
      title: Text("Ejercicio de Programacion"),
      content: Column(
        children: [
          Text("Programador: Anderson Guabil"),
          Text("Carrera: Desarrollo de Software")
        ],
      ),
    ),
  );
}