import 'package:app_01_at/screens/ahorroScreen.dart';
import 'package:app_01_at/screens/interesScreen.dart';
import 'package:app_01_at/screens/menuScreen.dart';
import 'package:app_01_at/screens/propinaScreen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(AppNav());
}

class AppNav extends StatelessWidget {
  const AppNav({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: "/",

      routes: {
        '/': (context) => Menuscreen(),
        '/propina': (context) => Propinascreen(),
        '/interes': (context) => Interesscreen(),
        '/ahorro': (context) => Ahorroscreen(),
      },
    );
  }
}
