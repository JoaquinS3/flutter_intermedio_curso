import 'package:flutter/material.dart';
import 'package:flutter_control_escolar/drawer.dart';

class Materia extends StatelessWidget {
  const Materia({super.key});

  static const materias = [
    {'id': 1, 'nombre':'Matematicas'},
    {'id': 2, 'nombre': 'Historia'},
    {'id': 3, 'nombre': 'Quimica'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      //drawer: MyDrawer(),
      endDrawer: MyDrawer(),
      body: 
      Stack(
        children: [
       Image.asset( 
              'assets/imagen2.jpg',
              height: double.infinity,
              width: double.infinity,
              fit: BoxFit.fill,
            ),
      SafeArea(
        child: ListView.separated(
          itemBuilder: (_, int index) =>GestureDetector(
            onTap: () {

              print("${materias[index]['nombre']} seleccionado");
             

            },
            child: Container(
              height: 50,
              //color: Colors.purple,
              margin: const EdgeInsets.all(5),
              
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    offset: Offset(20, 20),
                    blurRadius: 5,
                  ),
                ],
                gradient: LinearGradient(
                  colors: [Colors.green[400]!, Colors.green[800]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  )
              ),
              child: Column(
                children: [
                  Text("${materias[index]['nombre']}", 
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),),
                ],
              ),
            ),
          ), 
          separatorBuilder: (_, int index) {
            return Container(
              height: 2,
              color: Colors.black,
            );
          },
          itemCount: materias.length,
          ),
      ),
        ],
    ),
    );
  }
}