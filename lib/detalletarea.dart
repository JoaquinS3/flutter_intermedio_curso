
import 'package:flutter/material.dart';
import 'package:flutter_control_escolar/listatareas.dart';
import 'package:flutter_control_escolar/mylistview.dart';

class DetalleTarea extends StatelessWidget {

  const DetalleTarea ({Key? Key,required this.id}): super(key: Key); 

  final int id;

@override
  Widget build(BuildContext context) {

    var tarea = ListaTareas.tareas.firstWhere((element) => element['id']==id);

    print(tarea);


    return Scaffold(
      appBar: AppBar(
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
                alignment: Alignment.center,
                height: 50,
                width:  500,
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
                child: Text("Detalle Tarea",
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),),
                
                ),
            SizedBox(height: 20),
            Container(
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
              height: 150,
              width:  500,
              child: Container(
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
                  colors: [Colors.white, Colors.green[800]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  )
                ),
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("La tarea es: ${tarea['nombre']}"),
                    Text("La descripción es: ${tarea['descripcion']}"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
}}