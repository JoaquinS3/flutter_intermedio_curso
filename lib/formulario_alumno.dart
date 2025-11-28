import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_control_escolar/mylistview.dart';
import 'package:flutter_control_escolar/routes.dart';

class FormularioAlumno extends StatefulWidget {
  const FormularioAlumno({Key? key}) : super(key: key);
  @override
  FormularioAlumnoState createState(){
    return FormularioAlumnoState();
  }
}

class FormularioAlumnoState extends State<FormularioAlumno> {
final _formKey = GlobalKey<FormState>();
final crtlId= TextEditingController();
final crtlNombre= TextEditingController();
final crtlTelefono= TextEditingController();
String? genero;
bool nuevoalumno=true;
int idAlumnoForm=-1;
String? _selectedValue;
final List<String> _options = [
  'Hombre', 
  'Mujer', 
  'Otro'];

@override
  Widget build(BuildContext context) {
    Object? id  = ModalRoute.of(context)!.settings.arguments;
    if(id != null){
      nuevoalumno=false;
      var alumnoLista;
      if (idAlumnoForm == -1) {
        alumnoLista = Mylistview.alumnos.firstWhere((alumno) => alumno['id'] == id);
      }else{
        alumnoLista = Mylistview.alumnos.firstWhere((alumno) => alumno['id'] == idAlumnoForm);
      }
      
      crtlId.text = alumnoLista['id'].toString();
      crtlNombre.text = alumnoLista['nombre'];
      crtlTelefono.text = alumnoLista ['telefono'].toString();
      _selectedValue = alumnoLista ['genero'];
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
                enabled: nuevoalumno,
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
                controller: crtlTelefono, 
                decoration: InputDecoration(labelText: "Teléfono"), 
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                ],
                validator: (value){
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa un teléfono';
                  }
                  if(int.tryParse(value) == null){
                    return 'Ingresa un teléfono numerico';
                  }
                  return null;
                },),
              DropdownButton<String>(
                hint: Text("Selecciona un género"),
                value: _selectedValue,
                items: _options.map((String genero) {
                  return DropdownMenuItem<String>(
                    value: genero,
                    child: Text(genero),
                  );
                }).toList(),
                onChanged: (value) {
                  print(value);
                  setState(() {
                    _selectedValue = value;
                  });
                },
              ),

              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'Elege un género',
                  border: OutlineInputBorder(),
                  prefix: Icon(Icons.person),
                ),
                value: _selectedValue,
                items: _options.map((String genero) {
                    return DropdownMenuItem<String>(
                      value: genero,
                      child: Text(genero),
                    );
                  }).toList(),
                  onChanged: (value) {
                  print(value);
                  setState(() {
                    _selectedValue = value;
                  });

                  genero = _selectedValue;
                },
                validator: (value) =>
                  value == null || value.isEmpty ? 'Por favor selecciona un género' : null,
              ),
              ElevatedButton(onPressed: (){
                
                  if(_formKey.currentState!.validate()){
                  String idAlumno = crtlId.text;
                  String nombre = crtlNombre.text;
                  String telefono = crtlTelefono.text; 
                  
                  if(nuevoalumno){
                    Mylistview.alumnos.add({
                      'id': int.parse(idAlumno),
                      'nombre': nombre,
                      'telefono': int.parse(telefono),
                      'genero': genero,
                    });
                  
                  //guardar nuevo alumno
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Alumno Agregado"))
                );
                }else{
                  int index = Mylistview.alumnos.indexWhere((alumno) => alumno['id'] == id);

                  Mylistview.alumnos[index]={
                    'id': int.parse(idAlumno),
                    'nombre': nombre,
                    'telefono': int.parse(telefono),
                    'genero': genero,

                  };
                  idAlumnoForm  = int.parse(idAlumno);
                  ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Datos Actulizados"))
                );
                }

                Navigator.pushNamed(context, AppRoutes.rutaListaAlumnos);
                }
                  
              }, child: Text(nuevoalumno ? "Guardar" : "Actualizar Alumno"))
            ],
          )),
      )
    );
  }

}