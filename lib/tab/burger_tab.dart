import 'package:donut_app_8sc/utils/burger_tile.dart';
import 'package:flutter/material.dart';

class BurgerTab extends StatelessWidget {
  BurgerTab({super.key});

  //List of donuts
  final List burgerOnSale = [
    // donutFlavour, donutPrice, donutColor, donutImagePath, donutProvider
    ['Double Western Bacon', '100', Colors.brown, "lib/icons/dog.png", 'Carls JR.'],
    ['Huevo', '89', Colors.red, "lib/icons/dog.png", 'Mc. Donalds'],
    ['Black Death', '95', Colors.blue, "lib/icons/dog.png", 'Burger King'],
    ['Pitahaya', '50', Colors.purple, "lib/icons/dog.png", 'Don chuy'],

    ['Double Western Bacon', '100', Colors.brown, "lib/icons/dog.png", 'Carls JR.'],
    ['Huevo', '89', Colors.red, "lib/icons/dog.png", 'Mc. Donalds'],
    ['Black Death', '95', Colors.blue, "lib/icons/dog.png", 'Burger King'],
    ['Pitahaya', '50', Colors.purple, "lib/icons/dog.png", 'Don chuy'],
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
        itemCount: burgerOnSale.length ,
      //lo que se va a construir en el grids
      itemBuilder: (context, index){
        return BurgerTile(
          burgerFlavour: burgerOnSale[index][0],
          burgerPrice: burgerOnSale[index][1],
          burgerColor: burgerOnSale[index][2],
          burgerImagePath: burgerOnSale[index][3],
          burgerProvider: burgerOnSale[index][4],
        );
      }
    );
  }
}