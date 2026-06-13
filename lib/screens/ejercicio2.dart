import 'package:flutter/material.dart';

class Ejercicio2 extends StatelessWidget {
  const Ejercicio2({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: presionArt(),
    );
  }
}

class presionArt extends StatelessWidget {
  const presionArt({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 2")),
      body: Column(
        children: [
          Text("Ingrese la presion sistolica(mmHg)"),
          pSistolica(),
          SizedBox(height: 15),
          Text("Ingrese la presion diastolica(mmHg)"),
          pDiastolica(),
          SizedBox(height: 15),
          btnCalcular(context)
          
        ],
      ),


    );
  }
}

TextEditingController _presionSistolica = TextEditingController();
TextEditingController _presionDiastolica = TextEditingController();

Widget pSistolica(){
  return(
    TextField(
      controller: _presionSistolica,
      style: TextStyle(
        fontSize: 20,
      ),
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("Ingrese la presion"),
        )
    )
  );
}


Widget pDiastolica(){
  return(
    TextField(
      controller: _presionDiastolica,
      style: TextStyle(
        fontSize: 20,
      ),
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("Ingrese la presion"),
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
  
  int num1 = int.parse(_presionSistolica.text);
  int num2 = int.parse(_presionDiastolica.text);

  double pam = num2 +(num1-num2)/3;

  if(num1<num2){
    showDialog(context: context, builder:(context) => 
    AlertDialog(
      title: Text("Error"),
      content: Text("Valores Invalidos"),
    )
    ,);
  }else{
    showDialog(context: context, builder:(context) => 
  AlertDialog(
    title: Text("Presion Arterial"),
    content: Text("Resultado: $pam"),
  )
  ,);
  }

  

}

























