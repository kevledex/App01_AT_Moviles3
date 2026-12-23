import 'package:material_ui/material_ui.dart';

class Ahorroscreen extends StatelessWidget {
  const Ahorroscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ahorro mensual")),
      body: formulario(context),
    );
  }
}

Widget formulario(context) {
  TextEditingController _ahorro = TextEditingController();
  TextEditingController _meses = TextEditingController();
  TextEditingController _tasa = TextEditingController();

  return Center(
    child: Container(
      width: 250,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _ahorro,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text("Ahorro mensual"),
            ),
          ),
          Text(""),

          TextField(
            controller: _meses,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text("Cantidad de meses"),
            ),
          ),
          Text(""),

          TextField(
            controller: _tasa,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text("Interes mensual % (opcional)"),
            ),
          ),
          ElevatedButton(
            onPressed: () =>
                calcular(_ahorro.text, _meses.text, _tasa.text, context),
            child: Text("Calcular"),
          ),
        ],
      ),
    ),
  );
}

void calcular(ahorro, meses, tasa, context) {
  try {
    double ahorroMensual = double.parse(ahorro);
    int cantidadMeses = int.parse(meses);
    double interes = 0;

    if (tasa != "") {
      interes = double.parse(tasa);
    }

    if (ahorroMensual <= 0 || cantidadMeses <= 0 || interes < 0) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Error"),
          content: Text("Los valores deben ser positivos"),
        ),
      );
      return;
    }

    double total = 0;
    String detalle = "";

    for (int i = 1; i <= cantidadMeses; i++) {
      total = total + (total * interes / 100) + ahorroMensual;
      detalle = detalle + "Mes $i: \$${total.toStringAsFixed(2)}\n";
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Total ahorrado: \$${total.toStringAsFixed(2)}"),
        content: SingleChildScrollView(child: Text(detalle)),
      ),
    );
  } catch (e) {
    print(e);
  }
}
