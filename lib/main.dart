import 'package:material_ui/material_ui.dart';
import 'package:yes_no_app/config/theme/app_theme.dart';
import 'package:yes_no_app/presentation/screens/chat/chat_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      //Llamamos a la clase aparte que tiene el tema
      theme: AppTheme(selectColor: 4).theme(),

      //Quitar banderin de debug de la esquina
      debugShowCheckedModeBanner: false,

      title: 'Material App',
      home: const ChatScreen(),
        
        
        
        
        //FilledButton.tonal boton que pilla la paleta de colores de nuestra aplicacion
        //Center(child: FilledButton.tonal(onPressed: (){}, child: Text("Hola")))

    );
  }
}