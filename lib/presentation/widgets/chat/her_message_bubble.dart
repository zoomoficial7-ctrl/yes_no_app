import 'package:material_ui/material_ui.dart';


//Creamos un widget para el mensaje del usuario, que es un contenedor rojo con un texto dentro
class HerMessageBubble extends StatelessWidget {
  
  final String mensaje;

  const new({super.key, required this.mensaje});

  

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      //crossAxisAlignment es para alinear los hijos del Column, en este caso a la derecha
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          //BoxDecoration es un widget que nos permite poner un color de fondo y un borde redondeado al contenedor
          decoration: BoxDecoration(
            color: colors.secondary,
            //borderRadius es para poner un borde redondeado al contenedor, en este caso de 20.0
            borderRadius: BorderRadius.circular(10),
          ),
          //color: Colors.red,
          height: 60,
          width: 100,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(mensaje, style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255))),
          ),
        ),
        //SizedBox es un widget que nos permite poner un espacio entre dos widgets, en este caso entre el contenedor y el siguiente mensaje
       

      ]
    );
  }


} 