import 'package:donut_app_8sc/utils/smoothie_tile.dart';
import 'package:flutter/material.dart';

class SmoothieTab extends StatelessWidget {
  SmoothieTab({super.key});

  //List of donuts
  final List smoothieOnSale = [
    // donutFlavour, donutPrice, donutColor, donutImagePath, donutProvider
    ['Double Western Bacon', '100', Colors.brown, "lib/icons/duck.png", 'Carls JR.'],
    ['Huevo', '89', Colors.red, "lib/icons/duck.png", 'Mc. Donalds'],
    ['Black Death', '95', Colors.blue, "lib/icons/duck.png", 'Burger King'],
    ['Pitahaya', '50', Colors.purple, "lib/icons/duck.png", 'Don chuy'],

    ['Double Western Bacon', '100', Colors.brown, "lib/icons/duck.png", 'Carls JR.'],
    ['Huevo', '89', Colors.red, "lib/icons/duck.png", 'Mc. Donalds'],
    ['Black Death', '95', Colors.blue, "lib/icons/duck.png", 'Burger King'],
    ['Pitahaya', '50', Colors.purple, "lib/icons/duck.png", 'Don chuy'],
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      //se encarga de acomodar elementos dentro del grid
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //numero de columnas
        crossAxisCount:2,
        //Aspect Ratio
        childAspectRatio: 1 / 1.5,
        ),
        //Cuantos elemetnos
        itemCount: smoothieOnSale.length ,
      //lo que se va a construir en el grids
      itemBuilder: (context, index){
        return SmoothieTile(
          smoothieFlavour: smoothieOnSale[index][0],
          smoothiePrice: smoothieOnSale[index][1],
          smoothieColor: smoothieOnSale[index][2],
          smoothieImagePath: smoothieOnSale[index][3],
          smoothieProvider: smoothieOnSale[index][4],
        );
      }
    );
  }
}