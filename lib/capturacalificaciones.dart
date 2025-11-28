import 'package:flutter/material.dart';
import 'package:flutter_control_escolar/drawer.dart';

class Capturacalificaciones extends StatelessWidget {
  const Capturacalificaciones({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: MyDrawer(),
      body: Center(
        child: Stack(
          children: [
            Image.asset( 
              'assets/imagen2.jpg',
              height: double.infinity,
              width: double.infinity,
              fit: BoxFit.fill,
            ),
            Container(
              width: 280,
              height: 120,
              color: Colors.green,
            ),
            Align(
              alignment: Alignment.center,
              child: Container(
                width: 180,
                height: 140,
                color: Colors.white,
                child: const Center(
                  child: Text(
                    "Captura de Calificaciones",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}