import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/buttons.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ord.z Calculadora',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 253, 0, 0),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            padding: const EdgeInsets.all(18),
          ),
        ),
      ),
      home: const MyHomePage(title: 'Calculadora'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  final TextEditingController _ctrlDisplay = TextEditingController(text: "");
  double aux1 = 0;
  double aux2 = 0;
  String operacion = "";

  void setAux1(String sim) {
    operacion = sim;
    aux1 = double.parse(_ctrlDisplay.text);
    _ctrlDisplay.text = "";
  }

  void setAux2() {
    aux2 = double.parse(_ctrlDisplay.text);
    _ctrlDisplay.text = "";
  }

  void calcular() {
    double resultado = 0;

    if (operacion == "+") {
      resultado = aux1 + aux2;
    } else if (operacion == "-") {
      resultado = aux1 - aux2;
    } else if (operacion == "*") {
      resultado = aux1 * aux2;
    } else if (operacion == "/") {
      resultado = aux1 / aux2;
    }

    _ctrlDisplay.text = "$resultado";
  }

  Widget fila(List<Widget> botones) {
    return Row(
      children: botones
          .map(
            (b) => Expanded(
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: SizedBox(height: 70, child: b),
              ),
            ),
          )
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [

            // DISPLAY
            Container(
              height: 110,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              alignment: Alignment.bottomRight,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextField(
                controller: _ctrlDisplay,
                readOnly: true,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // BOTONES
            fila([
              ElevatedButton(onPressed: () => setAux1("AC"), child: const Text("AC")),
              ElevatedButton(onPressed: () => setAux1("()"), child: const Text("()")),
              ElevatedButton(onPressed: () => setAux1("%"), child: const Text("%")),
              ElevatedButton(onPressed: () => setAux1("/"), child: const Text("/")),
            ]),
            fila([
              Buttonlight(numero: "7", onClick: (_) => _ctrlDisplay.text += "7"),
              Buttonlight(numero: "8", onClick: (_) => _ctrlDisplay.text += "8"),
              Buttonlight(numero: "9", onClick: (_) => _ctrlDisplay.text += "9"),
              ElevatedButton(onPressed: () => setAux1("*"), child: const Text("*")),
            ]),
            fila([
              Buttonlight(numero: "4", onClick: (_) => _ctrlDisplay.text += "4"),
              Buttonlight(numero: "5", onClick: (_) => _ctrlDisplay.text += "5"),
              Buttonlight(numero: "6", onClick: (_) => _ctrlDisplay.text += "6"),
              ElevatedButton(onPressed: () => setAux1("-"), child: const Text("-")),
            ]),
            fila([
              Buttonlight(numero: "1", onClick: (_) => _ctrlDisplay.text += "1"),
              Buttonlight(numero: "2", onClick: (_) => _ctrlDisplay.text += "2"),
              Buttonlight(numero: "3", onClick: (_) => _ctrlDisplay.text += "3"),
              ElevatedButton(onPressed: () => setAux1("+"), child: const Text("+")),
            ]),
            fila([
              Buttonlight(numero: "0", onClick: (_) => _ctrlDisplay.text += "0"),
              const SizedBox(),
              ElevatedButton(
                onPressed: () {
                  setAux2();
                  calcular();
                },
                child: const Text("="),
              ),
              const SizedBox(),
            ]),
          ],
        ),
      ),
    );
  }
}
