import 'package:flutter/material.dart';
import '../models/pipe.dart';
import '../services/calculation_service.dart';
import '../widgets/input_field.dart';

class HazenScreen extends StatefulWidget {
  @override
  _HazenScreenState createState() => _HazenScreenState();
}

class _HazenScreenState extends State<HazenScreen> {
  Pipe? selectedPipe;

  final Q = TextEditingController();
  final D = TextEditingController();
  final L = TextEditingController();

  double? hf;

  void calculate() {
    double result = CalculationService.hazen(
      L: double.parse(L.text),
      Q: double.parse(Q.text),
      D: double.parse(D.text),
      C: selectedPipe!.cCoefficient,
    );

    setState(() => hf = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hazen-Williams")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [

            DropdownButtonFormField<Pipe>(
              hint: Text("Pipe Type"),
              value: selectedPipe,
              items: pipeDatabase.map((p) {
                return DropdownMenuItem(value: p, child: Text(p.name));
              }).toList(),
              onChanged: (v) => setState(() => selectedPipe = v),
            ),

            SizedBox(height: 10),

            InputField("Flow Q (m³/s)", Q),
            InputField("Diameter D (m)", D),
            InputField("Length L (m)", L),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: selectedPipe == null ? null : calculate,
              child: Text("Calculate"),
            ),

            if (hf != null)
              Padding(
                padding: EdgeInsets.only(top: 20),
                child: Text("Head Loss = ${hf!.toStringAsFixed(3)} m"),
              ),
          ],
        ),
      ),
    );
  }
}