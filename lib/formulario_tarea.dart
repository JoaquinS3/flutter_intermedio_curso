import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_control_escolar/listatareas.dart';
import 'package:flutter_control_escolar/routes.dart';

class FormularioTarea extends StatefulWidget {
  const FormularioTarea({Key? key}) : super(key: key);
  @override
  FormularioTareaState createState(){
    return FormularioTareaState();
  }
}

class FormularioTareaState extends State<FormularioTarea> {
final _formKey = GlobalKey<FormState>();
final crtlId= TextEditingController();
final crtlNombre= TextEditingController();
final crtlDescripcion= TextEditingController();
String? estado;
bool nuevatarea=true;
int idTareaForm=-1;
String? _selectedValue;
final List<String> _options = [
  'Completada', 
  'Pendiente', 
  'Otro'];

@override
  Widget build(BuildContext context) {
    Object? id  = ModalRoute.of(context)!.settings.arguments;
    if(id != null){
      nuevatarea=false;
      var tareaLista;
      if (idTareaForm == -1) {
        tareaLista = ListaTareas.tareas.firstWhere((tarea) => tarea['id'] == id);
      }else{
        tareaLista = ListaTareas.tareas.firstWhere((tarea) => tarea['id'] == idTareaForm);
      }
      
      crtlId.text = tareaLista['id'].toString();
      crtlNombre.text = tareaLista['nombre'];
      crtlDescripcion.text = tareaLista ['descripcion'].toString();
      _selectedValue = tareaLista ['estado'];
    }
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: (){
            Navigator.pop(context);
          }, icon: Icon(Icons.arrow_back))
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                enabled: nuevatarea,
                controller: crtlId, 
                decoration: InputDecoration(labelText: "ID"), 
                keyboardType: TextInputType.number,
                validator: (value){ 
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa un ID';
                  }
                  if(int.tryParse(value) == null){
                    return 'Ingresa un id numerico';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: crtlNombre, 
                decoration: InputDecoration(labelText: "Nombre", ), 
                keyboardType: TextInputType.text,
                validator: (value){ 
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa un nombre';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: crtlDescripcion, 
                decoration: InputDecoration(labelText: "Descripción"), 
                keyboardType: TextInputType.text,
                validator: (value){
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa una descripción';
                  }
                  return null;
                },),

              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'Elege un estado',
                  border: OutlineInputBorder(),
                  prefix: Icon(Icons.person),
                ),
                value: _selectedValue,
                items: _options.map((String estado) {
                    return DropdownMenuItem<String>(
                      value: estado,
                      child: Text(estado),
                    );
                  }).toList(),
                  onChanged: (value) {
                  print(value);
                  setState(() {
                    _selectedValue = value;
                  });

                  estado = _selectedValue;
                },
                validator: (value) =>
                  value == null || value.isEmpty ? 'Por favor selecciona un estado' : null,
              ),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: (){
                
                  if(_formKey.currentState!.validate()){
                  String idTarea = crtlId.text;
                  String nombre = crtlNombre.text;
                  String descripcion = crtlDescripcion.text; 
                  
                  if(nuevatarea){
                    ListaTareas.tareas.add({
                      'id': int.parse(idTarea),
                      'nombre': nombre,
                      'descripcion': descripcion,
                      'estado': estado,
                    });
                  
                  print(ListaTareas.tareas);
                  //guardar nuevo alumno
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Tarea Agregada"))
                );
                }else{
                  print('ELSE');

                  int index = ListaTareas.tareas.indexWhere((tarea) => tarea['id'] == int.parse(idTarea));

                  ListaTareas.tareas[index]={
                    'id': int.parse(idTarea),
                    'nombre': nombre,
                    'descripcion': descripcion,
                    'estado': estado,

                  };
                  idTareaForm  = int.parse(idTarea);
                  ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Datos Actulizados"))
                );
                }

                Navigator.pushNamed(context, AppRoutes.rutaListaTareas);
                }
                  
              }, child: Text(nuevatarea ? "Guardar" : "Actualizar Alumno"))
            ],
          )),
      )
    );
  }

}