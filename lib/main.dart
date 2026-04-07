import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// StatelessWidget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Energy Calculator',
      home: EnergyPage(),
    );
  }
}

class EnergyPage extends StatefulWidget {
  const EnergyPage({super.key});

  @override
  _EnergyPageState createState() => _EnergyPageState();
}

class _EnergyPageState extends State<EnergyPage> {
  final TextEditingController powerController = TextEditingController();
  final TextEditingController hoursController = TextEditingController();

  String result = '';

  void calculateEnergy() {
    double power = double.tryParse(powerController.text) ?? 0;
    double hours = double.tryParse(hoursController.text) ?? 0;

    double energy = power * hours;

    setState(() {
      result = 'Енергія: $energy кВт·год';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Енергетичний пристрій'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: powerController,
              decoration: InputDecoration(
                labelText: 'Потужність (кВт)',
              ),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: hoursController,
              decoration: InputDecoration(
                labelText: 'Час роботи (год)',
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculateEnergy,
              child: Text('Розрахувати'),
            ),
            SizedBox(height: 20),
            Text(
              result,
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}