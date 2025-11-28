import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            margin: EdgeInsets.all(0),
            decoration: BoxDecoration(
              color: Colors.green[400],
              image: DecorationImage(
                image: AssetImage("assets/imagen1.jpg"),
                fit: BoxFit.fill,
              ),
            ),child: Center(
              child: Text("Control Escolar",
              style: TextStyle(
                fontSize: 30,
                color: Colors.green[800],
              ),
            ),
            ),
          ),
Container(
  decoration: BoxDecoration(
    color: Colors.green[200],
    borderRadius: BorderRadius.only(
      bottomRight: Radius.circular(20),
      topLeft: Radius.circular(20),
    )
  ),
  child: ExpansionTile(
              leading: const Icon(Icons.group),
              title: const Text('Gestión de Alumnos'),
              // Los widgets que aparecen cuando el tile se expande
              children: <Widget>[
                // Submenú 1: Buscar Alumno
                ListTile(
                  title: const Text('Buscar Alumno'),
                  leading: const Icon(Icons.search),
                  onTap: () {
                    print("'/buscaralumno'");
                  },
                ),
                // Submenú 2: Añadir Alumno
                ListTile(
                  title: const Text('Añadir Nuevo'),
                  leading: const Icon(Icons.person_add),
                  onTap: () {
                    print("/nuevo alumno");
                  },
                ),
              ],
            ),
),


          ListTile(
            title: const Text("Lista de Alumnos"),
            leading: const Icon(Icons.list),
            onTap: () {
              Navigator.pushNamed(context, "/rutalistalumnos");
            },
          ),
          ListTile(
            title: const Text("Captura de Calificaciones"),
            leading: const Icon(Icons.edit),
            onTap: () {
              Navigator.pushNamed(context, "/capturacalificaciones");
            },
          ),
          ListTile(
            title: const Text("Materias"),
            leading: const Icon(Icons.book),
            onTap: () {
              Navigator.pushNamed(context, "/rutadematerias");
            },
          ),
          ListTile(
            title: const Text("Lista de Tareas"),
            leading: const Icon(Icons.task),
            onTap: () {
              Navigator.pushNamed(context, "/rutalistatareas");
            },
          ),
        ],
      ),
    );
  }
}