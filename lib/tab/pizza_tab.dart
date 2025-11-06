import 'package:donut_app_8sc/utils/pizza_tile.dart';
import 'package:flutter/material.dart';

class PizzaTab extends StatelessWidget {
  PizzaTab({super.key});

  //List of donuts
  final List smoothieOnSale = [
    // donutFlavour, donutPrice, donutColor, donutImagePath, donutProvider
    ['Double Western Bacon', '100', Colors.brown, "lib/icons/hamster.png", 'Carls JR.'],
    ['Huevo', '89', Colors.red, "lib/icons/hamster.png", 'Mc. Donalds'],
    ['Black Death', '95', Colors.blue, "lib/icons/hamster.png", 'Burger King'],
    ['Pitahaya', '50', Colors.purple, "lib/icons/hamster.png", 'Don chuy'],

    ['Double Western Bacon', '100', Colors.brown, "lib/icons/hamster.png", 'Carls JR.'],
    ['Huevo', '89', Colors.red, "lib/icons/hamster.png", 'Mc. Donalds'],
    ['Black Death', '95', Colors.blue, "lib/icons/hamster.png", 'Burger King'],
    ['Pitahaya', '50', Colors.purple, "lib/icons/hamster.png", 'Don chuy'],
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
        return PizzaTile(
          pizzaFlavour: smoothieOnSale[index][0],
          pizzaPrice: smoothieOnSale[index][1],
          pizzaColor: smoothieOnSale[index][2],
          pizzaImagePath: smoothieOnSale[index][3],
          pizzaProvider: smoothieOnSale[index][4],
        );
      }
    );
  }
}