import 'package:material_ui/material_ui.dart';
import 'package:yes_no_app/presentation/widgets/chat/her_message_bubble.dart';

class MessageFieldBox extends StatelessWidget {
   new({super.key});

  @override
  Widget build(BuildContext context) {

     final textController = TextEditingController();

     final focusNode = FocusNode();

    //Siempre que quiera poner el tamaño de la pantalla, tengo que poner MediaQuery.of(context).size, para que me devuelva el tamaño de la pantalla
    final size = MediaQuery.of(context).size;
    //Theme.of(context).colorScheme me devuelve la paleta de colores de la aplicacion, que hemos definido en AppTheme
    final colors = Theme.of(context).colorScheme;

    //Hacemos una constante para cambiar el color del borde del TextFormField, que es un OutlineInputBorder y focusedBorder de una sola vez 
    final colorBarra = OutlineInputBorder(
          //BorderSide es un atributo de OutlineInputBorder que nos permite poner un color al borde del TextFormField, en este caso el color primario de la paleta de colores de nuestra aplicacion
          borderSide: BorderSide(color: colors.primary),

          //BorderRadius es un atributo de OutlineInputBorder que nos permite poner un borde redondeado al TextFormField, en este caso de 20.0
          borderRadius: BorderRadius.circular(10),
          );

    //Hacemos una constante para dejar el codigo mas limpio 
    final inputDecoration = InputDecoration(
        //Filled es un atributo de InputDecoration que nos permite poner un color de fondo al TextFormField, en este caso el color primario de la paleta de colores de nuestra aplicacion
        filled: true,
        
        //HintText es un atributo de InputDecoration que nos permite poner un texto dentro del TextFormField, en este caso "Escribe un mensaje"
        hintText: 'Escribe un mensaje',
        //suffixIcon es un atributo de InputDecoration que nos permite poner un icono al final del TextFormField, en este caso un icono de enviar
        suffixIcon: IconButton(
          icon: Icon(Icons.send),
          onPressed: () {
            //Aqui iria la logica para enviar el mensaje
            //Por ejemplo, podriamos obtener el valor del TextFormField y enviarlo a un servicio
            final textValue = textController.value.text;
            textController.clear(); //Limpiamos el TextFormField despues de enviar el mensaje
          },

        ),
        //EnabledBorder es un atributo de InputDecoration que nos permite poner un borde al TextFormField, en este caso un borde redondeado con el color primario de la paleta de colores de nuestra aplicacion
        enabledBorder: colorBarra,

        focusedBorder: colorBarra,
        ); 
   

    return TextFormField(
      
      keyboardType: TextInputType.text, //keyboardType es un atributo de TextFormField que nos permite poner el tipo de teclado que queremos que se muestre, en este caso el teclado normal
      controller: textController,
      //Decoration es un atributo de TextFormField que nos permite poner un borde, un icono, un label, etc. al TextFormField
      decoration: inputDecoration,
      focusNode: focusNode, //FocusNode es un atributo de TextFormField que nos permite controlar el foco del TextFormField, en este caso para que se pueda enfocar y desenfocar el TextFormField
      onFieldSubmitted: (value) {

       
        //Aqui iria la logica para enviar el mensaje cuando se pulsa enter
        //Por ejemplo, podriamos obtener el valor del TextFormField y enviarlo a un servicio
        textController.clear(); //Limpiamos el TextFormField despues de enviar el mensaje
        focusNode.requestFocus(); //Volvemos a enfocar el TextFormField despues de enviar el mensaje
      },
      
  );
  }
}