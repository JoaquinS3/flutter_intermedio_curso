import 'package:flutter/material.dart';
import 'package:flutter_control_escolar/drawer.dart';
import 'package:flutter_control_escolar/routes.dart';

class ListaTareas extends StatefulWidget {
  const ListaTareas({super.key});

  static List tareas = [
    {'id': 1, 'nombre': 'Proyecto 1', 'descripcion': 'Tarea 1', 'estado': 'Pendiente'},
    {'id': 2, 'nombre': 'Proyecto 2', 'descripcion': 'Tarea 2', 'estado': 'Completada'},
    {'id': 3, 'nombre': 'Proyecto 3', 'descripcion': 'Tarea 3', 'estado': 'Pendiente'}, 
    {'id': 4, 'nombre': 'Proyecto 4', 'descripcion': 'Tarea 4', 'estado': 'Completada'},
    {'id': 5, 'nombre': 'Proyecto 5', 'descripcion': 'Tarea 5', 'estado': 'Pendiente'},
  ];

  @override
  State<ListaTareas> createState() => _ListaTareasState();
}

class _ListaTareasState extends State<ListaTareas> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      //drawer: MyDrawer(),
      drawer: MyDrawer(),
      body: SafeArea(
        child: ListView.separated(
          itemBuilder: (_, int index) =>GestureDetector(
            child: Container(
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
          itemCount: ListaTareas.tareas.length,
          ),
      ),
      floatingActionButton: getBotonFloatNuevaTarea(),
    );
  }

  getListTitleElementLista(index,context) {
    return ListTile(
      leading: IconButton(onPressed: (){
        Navigator.pushNamed(context, AppRoutes.rutaDetalleTarea,
          arguments: ListaTareas.tareas[index]['id']
        );
      }, icon: Icon(Icons.remove_red_eye), tooltip: "Mostrar"),
      title: Text("${ListaTareas.tareas[index]['nombre']}"),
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
            Navigator.pushNamed(context, AppRoutes.rutaFormularioTarea,
              arguments: ListaTareas.tareas[index]['id']
            );
          }), icon: Icon(Icons.edit), tooltip: "Editar"),
        ],),
    );
  }

  getAlert(index,context){  
    return AlertDialog(
      title: Text("Estas seguro de eliminar?"),
      content: Text("Se eliminara ${ListaTareas.tareas[index]['nombre']}"),
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text('Cancelar')),
      TextButton(onPressed: (){
          setState(() {
            ListaTareas.tareas.removeWhere((item) => item['id'] == ListaTareas.tareas[index]['id']);
          });
          Navigator.pop(context);
      }, child: Text('Aceptar'))],
    );
  }

  getBotonFloatNuevaTarea(){
    return FloatingActionButton(
      onPressed: (){
        Navigator.pushNamed(context, AppRoutes.rutaFormularioTarea);
      },
      child: Icon(Icons.add),
      tooltip: "Agregar Nueva Tarea",
    );
  }
}