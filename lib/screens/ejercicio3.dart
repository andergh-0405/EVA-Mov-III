import 'package:flutter/material.dart';

class Ejercicio3 extends StatelessWidget {
  const Ejercicio3({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: costoViaje(),
    );
  }
}

class costoViaje extends StatelessWidget {
  const costoViaje ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 3")),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/akasa.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Text("Ingrese la distancia del viaje(km)"),
            distanciaKm(),
            SizedBox(height: 15),
            Text("Ingrese la eficiencia del auto (km/litro)"),
            eficienciaKm(),
            SizedBox(height: 15),
            Text("Ingrese el precio del combustible"),
            precioGasolina(),
            SizedBox(height: 15),
            btnCalcular(context),
          ],
        ),
      ),
    );
  }
}

TextEditingController _distancia = TextEditingController();
TextEditingController _eficiencia = TextEditingController();
TextEditingController _precioCombustible = TextEditingController();

Widget distanciaKm(){
  return(
    TextField(
      controller: _distancia,
      style: TextStyle(
        fontSize: 20,
      ),
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("Ingrese la distancia"),
        )
    )
  );
}


Widget eficienciaKm(){
  return(
    TextField(
      controller: _eficiencia,
      style: TextStyle(
        fontSize: 20,
      ),
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("Ingrese la eficiencia"),
        )
    )
  );
}

Widget precioGasolina(){
  return(
    TextField(
      controller: _precioCombustible,
      style: TextStyle(
        fontSize: 20,
      ),
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("Ingrese el precio del combustible"),
        )
    )
  );
}

Widget btnCalcular(context){
  return(
    ElevatedButton.icon(
    onPressed: ()=>resultado(context),
    label: Text("Calcular",style: TextStyle(fontSize: 20),),
    icon: Icon(Icons.calculate, size: 40,),)
  );
}

void resultado(BuildContext context){
  
  int num1 = int.parse(_distancia.text);
  double num2 = double.parse(_precioCombustible.text);
  int num3 = int.parse(_eficiencia.text);

  double costo = num1*num2;

  if(num3 <= 0){
    showDialog(context: context, builder:(context) => 
    AlertDialog(
      title: Text("Error"),
      content: Text("Valores Invalidos"),
    )
    ,);
  }else{
    showDialog(context: context, builder:(context) => 
  AlertDialog(
    title: Text("Costo de Viaje"),
    content: Text("Total: $costo"),
  )
  ,);
  }


}