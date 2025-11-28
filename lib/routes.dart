import 'package:flutter/material.dart';
import 'package:flutter_control_escolar/capturacalificaciones.dart';
import 'package:flutter_control_escolar/detallealumno.dart';
import 'package:flutter_control_escolar/detalletarea.dart';
import 'package:flutter_control_escolar/formulario_alumno.dart';
import 'package:flutter_control_escolar/formulario_tarea.dart';
import 'package:flutter_control_escolar/listatareas.dart';
import 'package:flutter_control_escolar/materia.dart';
import 'package:flutter_control_escolar/mylistview.dart';


class AppRoutes {
  static const String rutaDetalleAlumno = "/rutadetallealumno";
  static const String rutaCapturaCalificaciones = "/capturacalificaciones";
  static const String rutaListaAlumnos = "/rutalistalumnos";
  static const String rutaDeMaterias = "/rutadematerias";
  static const String rutaAltaAlumno = "/rutaaltaalumno";
  static const String rutaFormularioAlumno = "/rutaformularioalumno";
  static const String rutaListaTareas = "/rutalistatareas";
  static const String rutaFormularioTarea = "/rutaformulariotarea";
  static const String rutaDetalleTarea = "/rutadetalletarea";

static final Map<String, Widget Function(BuildContext)> appRoutes ={
  
  "/rutadetallealumno":(context){
    final idalumno = ModalRoute.of(context)!.settings.arguments as int;
    return  DetalleAlumno(
      id: idalumno,
    );
  },

  "/capturacalificaciones":(context) {
    return Capturacalificaciones();
  },

  "/rutalistalumnos":(context) {
    return const Mylistview();
  },

  "/rutadematerias":(context) {
    return const Materia();
  },

  "/rutaaltaalumno":(context) {
    return const Materia();
  },

  "/rutaformularioalumno":(context) {
    return FormularioAlumno();
  },

  "/rutalistatareas":(context) {
    return const ListaTareas();
  },
  "/rutaformulariotarea":(context) {
    return const FormularioTarea();
  },

  "/rutadetalletarea":(context) {
    final idtarea = ModalRoute.of(context)!.settings.arguments as int;
    return  DetalleTarea(
      id: idtarea,
    );
  },


};
}