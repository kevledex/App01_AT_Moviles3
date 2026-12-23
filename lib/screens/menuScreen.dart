import 'package:material_ui/material_ui.dart';

class Menuscreen extends StatelessWidget {
  const Menuscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculadoras")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, '/propina'),
              child: Text("Calcular propinas"),
            ),
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, '/interes'),
              child: Text("Calcular interes simple"),
            ),
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, '/ahorro'),
              child: Text("Calcular ahorro mensual"),
            ),
          ],
        ),
      ),
    );
  }
}
