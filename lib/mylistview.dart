import 'package:flutter/material.dart';
import 'package:flutter_control_escolar/drawer.dart';
import 'package:flutter_control_escolar/routes.dart';

class Mylistview extends StatefulWidget {
  const Mylistview({super.key});

  static List alumnos = [
    {'id': 1, 'nombre': 'Juan Perez', 'telefono': '5551234', 'genero': 'Hombre'},
    {'id': 2, 'nombre': 'Maria Lopez', 'telefono': '5555678', 'genero': 'Mujer'},
    {'id': 3, 'nombre': 'Carlos Sanchez', 'telefono': '5558765', 'genero': 'Hombre'}, 
    {'id': 4, 'nombre': 'Ana Gomez', 'telefono': '5554321', 'genero': 'Mujer'},
    {'id': 5, 'nombre': 'Luis Rodriguez', 'telefono': '5556789', 'genero': 'Hombre'},
  ];

  @override
  State<Mylistview> createState() => _MylistviewState();
}

class _MylistviewState extends State<Mylistview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      //drawer: MyDrawer(),
      drawer: MyDrawer(),
      body: SafeArea(
        child: ListView.separated(
          itemBuilder: (_, int index) =>GestureDetector(
            /*onTap: () {
              print("${Mylistview.alumnos[index]['nombre']} seleccionado");
              Navigator.pushNamed(context, "/rutadetallealumno",
                arguments: Mylistview.alumnos[index]['id']
              );
            },*/
            child: Container(
              //height: 50,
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
                  getListTitleElementLista(index, context),
                  /*Text("${Mylistview.alumnos[index]['nombre']}", 
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),),*/
                  //Text("${Mylistview.alumnos[index]['telefono']}"),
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
          itemCount: Mylistview.alumnos.length,
          ),
      ),
      floatingActionButton: getBotonFloatNuevoAlumno(),
    );
  }

  getListTitleElementLista(index,context) {
    return ListTile(
      leading: IconButton(onPressed: (){
        Navigator.pushNamed(context, AppRoutes.rutaDetalleAlumno,
          arguments: Mylistview.alumnos[index]['id']
        );
      }, icon: Icon(Icons.remove_red_eye), tooltip: "Mostrar"),
      title: Text("${Mylistview.alumnos[index]['nombre']}"),
      trailing: Wrap(
        spacing: 10,
        children: [
          IconButton(onPressed: ((){
            showDialog(
              context: context, 
              builder: (BuildContext context)=> getAlert(index, context),
              
            );
          }), icon: Icon(Icons.delete), tooltip: "Eliminar"),
          IconButton(onPressed: ((){
            Navigator.pushNamed(context, AppRoutes.rutaFormularioAlumno,
              arguments: Mylistview.alumnos[index]['id']
            );
          }), icon: Icon(Icons.edit), tooltip: "Editar"),
        ],),
    );
  }

  getAlert(index,context){  
    return AlertDialog(
      title: Text("Estas seguro de eliminar?"),
      content: Text("Se eliminara ${Mylistview.alumnos[index]['nombre']}"),
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text('Cancelar')),
      TextButton(onPressed: (){
          setState(() {
            Mylistview.alumnos.removeWhere((item) => item['id'] == Mylistview.alumnos[index]['id']);
          });
          Navigator.pop(context);
      }, child: Text('Aceptar'))],
    );
  }

  getBotonFloatNuevoAlumno(){
    return FloatingActionButton(
      onPressed: (){
        Navigator.pushNamed(context, AppRoutes.rutaFormularioAlumno);
      },
      child: Icon(Icons.add),
      tooltip: "Agregar Nuevo Alumno",
    );
  }
}