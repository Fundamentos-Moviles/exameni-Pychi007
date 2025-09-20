import 'package:flutter/material.dart';
import 'package:examen1/constantes.dart' as cons;
import 'dart:math';

class Examen extends StatefulWidget {
  const Examen({super.key});

  @override
  State<Examen> createState() => _ExamenState();
}

class _ExamenState extends State<Examen> {
  int mina = -1;
  final Set<int> revelados = {};

  @override
  void initState() {
    super.initState();
    mina = Random().nextInt(36);
  }
  // Función para reiniciar el juego.
  void _startGame() {
    setState(() {
      mina = Random().nextInt(36); 
      revelados.clear();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cons.blanco,

      appBar: AppBar(
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            const Text('Buscaminas'),
            const SizedBox(width: 8),
            Text(
              'Emiliano Martinez Pichardo',
              style: TextStyle(
                fontSize: 12.0,
                color: cons.gris,
              ),
            ),
          ],
        ),
        backgroundColor: cons.blanco,
      ),

      body: SafeArea(

        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: GridView.builder(
            itemCount: 36,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 6,
              crossAxisSpacing: 12.0,
              mainAxisSpacing: 12.0,
            ),
            itemBuilder: (BuildContext context, int index) {

              bool isRevealed = revelados.contains(index);//Si index no esta en la lista es true
              bool isRedButton = (index == mina);//Si index es la mina es true

              Color buttonColor;
              
              if (isRevealed) {
                // Si el botón ha sido revelado muestra su color verdadero.
                buttonColor = isRedButton ? cons.rojo : cons.verde;
                
              } else {
                // Si no, muestra el color oculto.
                buttonColor = cons.gris;
              }
           
              return InkWell(
                onTap: () {
                  if (isRevealed) return;//ya fue presionado el boton
                  setState(() {
                    revelados.add(index); // Añade el boton a la lista de revelados
                    // Si se presionó la mina se acaba
                    if (isRedButton) {
                      revelados.addAll(List.generate(36, (i) => i));//todo se hace verde
                    }
                  });
                  
                  String message = isRedButton
                      ? '¡BOOM!'
                      : 'Ufff';
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(message),
                      duration: const Duration(milliseconds: 400),
                    ),
                  );
                },
                //Redondear las cuadraditos y cambio de color
                borderRadius: BorderRadius.circular(8.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: buttonColor,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              );
            },
          ),
        ),
      ),
      
      floatingActionButton: FloatingActionButton(
        onPressed: _startGame,
        tooltip: 'Reiniciar Juego',
        backgroundColor: cons.blanco,
        child: const Icon(Icons.refresh, color: cons.negro),
      ),
    );
  }
}