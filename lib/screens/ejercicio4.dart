import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Ejercicio4 extends StatelessWidget {
  const Ejercicio4({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ciudades(),
    );
  }
}

class ciudades extends StatelessWidget {
  const ciudades({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Api"),),
      body: Column(
        children: [
          Text("Ciudades"),
          Expanded(child: apiCiudad())
        ],
      ),
    );
  }
}


Future <List> leerCiudades(String url) async {
   print(")))))))#####&&&&&&&");
  final peticion = await http.get(Uri.parse(url));
  return json.decode(peticion.body)['ciudades']; //cuando tengas algunas colecciones nombres
}

//Lista externa
Widget apiCiudad(){

  String url ="https://jritsqmet.github.io/web-api/ciudades2.json";
  return(FutureBuilder(future: leerCiudades(url), builder:(context, snapshot) {
    if(snapshot.hasData){
      final data = snapshot.data!;
      return ListView.builder(itemCount: data.length, itemBuilder:(context, index) {
        final item =data[index];
        return(ListTile(
          title: Text("${item['nombre']}"),
          subtitle: Text(item['descripcion']),
          leading: Image.network(item['informacion']['imagen']),
        ));
      },);
    }else{
      return(CircularProgressIndicator());
    }
  },));
}