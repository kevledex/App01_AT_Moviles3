import 'package:material_ui/material_ui.dart';

class Interesscreen extends StatelessWidget {
  const Interesscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Interes simple")),
      body: formulario(context),
    );
  }
}

Widget formulario(context) {
  TextEditingController _capital = TextEditingController();
  TextEditingController _tasa = TextEditingController();
  TextEditingController _tiempo = TextEditingController();

  return Center(
    child: Container(
      width: 250,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _capital,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text("Capital inicial"),
            ),
          ),
          Text(""),

          TextField(
            controller: _tasa,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text("Tasa de interes anual (%)"),
            ),
          ),
          Text(""),

          TextField(
            controller: _tiempo,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text("Tiempo en años"),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () =>
                    calcular(_capital.text, _tasa.text, _tiempo.text, context),
                child: Text("Calcular"),
              ),
              ElevatedButton(
                onPressed: () {
                  _capital.text = "";
                  _tasa.text = "";
                  _tiempo.text = "";
                },
                child: Text("Limpiar"),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

void calcular(capital, tasa, tiempo, context) {
  try {
    double capitalInicial = double.parse(capital);
    double tasaInteres = double.parse(tasa);
    double anios = double.parse(tiempo);

    if (capitalInicial <= 0 || tasaInteres <= 0 || anios <= 0) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Error"),
          content: Text("Los valores deben ser positivos"),
        ),
      );
      return;
    }

    double montoFinal = capitalInicial * (1 + (tasaInteres * anios / 100));
    double interes = montoFinal - capitalInicial;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Resultado"),
        content: Text(
          "Capital inicial: \$${capitalInicial.toStringAsFixed(2)} \nInteres generado: \$${interes.toStringAsFixed(2)} \nMonto final: \$${montoFinal.toStringAsFixed(2)}",
        ),
      ),
    );
  } catch (e) {
    print(e);
  }
}
