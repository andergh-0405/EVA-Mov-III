import 'package:eva_movi/main.dart';
import 'package:eva_movi/screens/ejercicio1.dart';
import 'package:eva_movi/screens/ejercicio2.dart';
import 'package:eva_movi/screens/ejercicio3.dart';
import 'package:eva_movi/screens/ejercicio4.dart';
import 'package:flutter/material.dart';

class MiDrawers extends StatelessWidget {
  const MiDrawers({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          ListTile(title: Text("Home"),
          onTap: ()=>Navigator.push(context, MaterialPageRoute(builder:(context) => MainApp(),)),
          ),

          ListTile(title: Text("Ejercicio 1"),
          onTap: ()=>Navigator.push(context, MaterialPageRoute(builder:(context) => Ejercicio1(),)),
          ),

          ListTile(title: Text("Ejercicio 2"),
          onTap: ()=>Navigator.push(context, MaterialPageRoute(builder:(context) => Ejercicio2(),)),
          ),

          ListTile(title: Text("Ejercicio 3"),
          onTap: ()=>Navigator.push(context, MaterialPageRoute(builder:(context) => Ejercicio3(),)),
          ),

          ListTile(title: Text("Ejercicio 4"),
          onTap: ()=>Navigator.push(context, MaterialPageRoute(builder:(context) => Ejercicio4(),)),
          )
        ],
      ),
    );
  }
}