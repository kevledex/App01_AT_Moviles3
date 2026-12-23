import 'package:material_ui/material_ui.dart';

class Propinascreen extends StatelessWidget {
  const Propinascreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Propinas")),
      body: formulario(context),
    );
  }
}

Widget formulario(context) {
  TextEditingController _cuenta = TextEditingController();
  TextEditingController _personalizado = TextEditingController();

  return Center(
    child: Container(
      width: 250,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _cuenta,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text("Ingresa la cuenta"),
            ),
          ),
          Text(""),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => calcular(_cuenta.text, "10", context),
                child: Text("10%"),
              ),
              ElevatedButton(
                onPressed: () => calcular(_cuenta.text, "15", context),
                child: Text("15%"),
              ),
              ElevatedButton(
                onPressed: () => calcular(_cuenta.text, "20", context),
                child: Text("20%"),
              ),
            ],
          ),
          Text(""),

          TextField(
            controller: _personalizado,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text("Porcentaje personalizado"),
            ),
          ),
          ElevatedButton(
            onPressed: () =>
                calcular(_cuenta.text, _personalizado.text, context),
            child: Text("Calcular personalizado"),
          ),
        ],
      ),
    ),
  );
}

void calcular(cuenta, porcentaje, context) {
  try {
    double precio = double.parse(cuenta);
    double porcentajePropina = double.parse(porcentaje);

    if (precio <= 0 || porcentajePropina <= 0) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Error"),
          content: Text("Los valores deben ser positivos"),
        ),
      );
      return;
    }

    double propina = precio * porcentajePropina / 100;
    double total = precio + propina;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Total"),
        content: Text(
          "La propina es \$${propina.toStringAsFixed(2)} \nEl total es \$${total.toStringAsFixed(2)}",
        ),
      ),
    );
  } catch (e) {
    print(e);
  }
}
