import 'package:material_ui/material_ui.dart';


//Creamos un widget para el mensaje del usuario, que es un contenedor rojo con un texto dentro
class HerMessageBubble extends StatelessWidget {
  const new({super.key});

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
            child: Text('Sint veniam tempor ',style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255))),
          ),
        ),
        //SizedBox es un widget que nos permite poner un espacio entre dos widgets, en este caso entre el contenedor y el siguiente mensaje
        SizedBox(height: 5,),
        _imageBubble(),
        SizedBox(height: 5,),

      ]
    );
  }
}

class _imageBubble extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    //MediaQuery es un widget que nos permite obtener el tamaño de la pantalla, en este caso para poner la imagen del mensaje con un tamaño proporcional a la pantalla
    final size = MediaQuery.of(context).size; 
    //Ponemos la imagen con un tamaño proporcional a la pantalla, en este caso 20% del ancho y 20% del alto
    size.width;
    size.height ;
    //ClipRRect es un widget que nos permite recortar un widget con una forma, en este caso un rectangulo con bordes redondeados
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        'https://yesno.wtf/assets/yes/6-304e564038051dab8a5aa43156cdc20d.gif',
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer, //Sirve para que la imagen cargue aunque solo se cargue en su servidor
        width: size.width * 0.6,
        height: 150,
        fit: BoxFit.cover, //BoxFit.cover es para que la imagen se ajuste al tamaño del contenedor, en este caso recortando la imagen si es necesario
        
        //loadingBuilder es un atributo de Image.network que nos permite mostrar un widget mientras se carga la imagen, en este caso un CircularProgressIndicator
        loadingBuilder: (context, child, loadingProgress) {
          if ( loadingProgress == null) 
          {
            return child;
          } 
          return CircularProgressIndicator(
            //loadingProgress es un objeto que nos permite obtener el progreso de la carga de la imagen, en este caso para mostrar un indicador de carga mientras se carga la imagen
            value: loadingProgress.expectedTotalBytes != null
            //Si expectedTotalBytes es null, significa que no se puede calcular el progreso de la carga, en este caso mostramos un indicador de carga indeterminado
                ? loadingProgress.cumulativeBytesLoaded /
                    loadingProgress.expectedTotalBytes!
                : null,
          );
        },
        
      ),
    );
  }
  

}  