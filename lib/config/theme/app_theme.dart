import 'package:material_ui/material_ui.dart'; 
//importM para poner paqueteria de una 

 //Diferentes colores
const Color c1 = Color.fromARGB(0, 216, 32, 32);
const Color c2 = Color.fromARGB(0, 236, 232, 232);
const Color c3 = Color.fromARGB(0, 14, 209, 160);
const Color c4 = Color.fromARGB(0, 132, 9, 136);
const Color c5 = Color.fromARGB(0, 214, 201, 10);
  
List<Color> color = [
    c1,c2,c3,c4,c5
];

class AppTheme{
 

 //Atributo para elegir el color
 final int selectColor;

  new({required this.selectColor})
  //Assert para que el selectColor este entre 0 y 4, si no lanza un error , se usa para validar parametros
  : assert(selectColor >= 0 && selectColor < 5, 'selectColor must be between 0 and 4');


  ThemeData theme()
  {
    return ThemeData(

      //Usamos el color que hemos seleccionado en la lista de colores
      colorSchemeSeed: color[selectColor],
      //brightness: Brightness.dark,  //Para poner el tema oscuro o claro, si no se pone coge el del sistema

    );

  }


}