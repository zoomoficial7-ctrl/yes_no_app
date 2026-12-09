import 'package:material_ui/material_ui.dart';
import 'package:yes_no_app/presentation/widgets/chat/her_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box.dart';

//stless para crear un widget sin estado, que no cambia y poder usarlo en cualquier parte de la aplicacion
//ctrl + . para crear constructor
//ctrl +  espacio para ver los metodos que tiene la clase

class ChatScreen extends StatelessWidget {

  const new({super.key});
  

  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(
        title: Text('Raul'),
        //leading es para poner un widget a la izquierda del titulo, en este caso un avatar
        //CircleAvatar es un widget que muestra una imagen en forma de circulo
        //Padding es un widget que añade espacio alrededor de otro widget, en este caso alrededor del CircleAvatar
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            //CircleAvatar tiene un atributo backgroundImage que es de tipo ImageProvider.
            //backgroundImage es para poner una imagen de fondo al CircleAvatar, en este caso una imagen de internet
            backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_Tw1kdQ6c_1OMMD07lpl8AH5z0dzFTPwCeIlh3TuYtA&s=10'),
          ),
        ),
      ),

      body: ChatView()
    );
  }
}

//Creamos un widget para el cuerpo de la pantalla de chat, que es donde se mostraran los mensajes y el input para enviar mensajes
//Se llamara mas adelante desde el body del Scaffold de la pantalla de chat
class ChatView extends StatelessWidget {
  
  const new({super.key}); 
  
  @override
  Widget build(BuildContext context) {

    final hisMessages = [
      "Hola, ¿cómo estás?",
      "¿Qué has hecho hoy?",
      "¿Quieres salir a caminar?",
    ];

    final myMessages = [
      "Estoy bien, gracias. ¿Y tú?",
      "Hoy he estado trabajando en un proyecto de Flutter.",
      "Sí, me encantaría.",
    ];

    //Creamos un Column para poner los mensajes y el input de enviar mensajes, uno encima del otro
    //SafeArea es un widget que nos permite poner un widget dentro de un area segura, es decir, que no se solape con la barra de estado, la barra de navegacion o el notch del dispositivo
    return SafeArea(
      child: Padding(
        //padding tiene la propiedad symmetric que nos permite poner un padding simetrico, en este caso horizontal de 10.0
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          children: [
          //Expanded es un widget que ocupa todo el espacio disponible, en este caso para los mensajes
          //Container es un widget que nos permite poner un color de fondo, en este caso rojo para los mensajes
          Expanded(
            //ListView.builder es un widget que nos permite crear una lista de widgets de manera dinamica, en este caso para los mensajes
            child: ListView.builder(
            //itemCount es el numero de elementos que tendra la lista, en este caso 10 mensajes
            itemCount: myMessages.length + hisMessages.length,  
            //itemBuilder es una funcion que nos permite construir cada elemento de la lista, en este caso un Text con el mensaje
            itemBuilder: (context, index)
            {
              if(index % 2 == 0)
              {
                 
                return HerMessageBubble(mensaje: hisMessages[index ~/ 2]);
              }
              else
              {
                return MyMessageBubble(mensaje: myMessages[index ~/ 2]);
              }           
            })),
            MessageFieldBox(),
        ],),
      ),
    );
  }
}