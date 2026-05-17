import 'package:flutter/material.dart';

class WeightConverter extends StatefulWidget {
  const WeightConverter({super.key});

  @override
  State<WeightConverter> createState() => _WeightConverterState();
}

class _WeightConverterState extends State<WeightConverter> {
  // Units from your proposal
  final List<String> _units = ['Grams', 'Kilograms', 'Pounds'];
  
  String _fromUnit = 'Kilograms';
  String _toUnit = 'Pounds';
  double _inputValue = 0.0;
  double _result = 0.0;

  void _calculateConversion() {
    double inGrams = 0.0;
    
    // 1. Convert input to Grams first
    switch (_fromUnit) {
      case 'Grams': inGrams = _inputValue; break;
      case 'Kilograms': inGrams = _inputValue * 1000; break;
      case 'Pounds': inGrams = _inputValue * 453.592; break;
    }

    // 2. Convert from Grams to target unit
    double output = 0.0;
    switch (_toUnit) {
      case 'Grams': output = inGrams; break;
      case 'Kilograms': output = inGrams / 1000; break;
      case 'Pounds': output = inGrams / 453.592; break;
    }

    setState(() {
      _result = output;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          TextField(
            decoration: const InputDecoration(
              labelText: 'Enter Weight',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            onChanged: (value) {
              setState(() {
                _inputValue = double.tryParse(value) ?? 0.0;
              });
              _calculateConversion();
            },
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              DropdownButton<String>(
                value: _fromUnit,
                items: _units.map((String unit) {
                  return DropdownMenuItem<String>(value: unit, child: Text(unit));
                }).toList(),
                onChanged: (value) {
                  setState(() { _fromUnit = value!; });
                  _calculateConversion();
                },
              ),
              const Icon(Icons.arrow_forward),
              DropdownButton<String>(
                value: _toUnit,
                items: _units.map((String unit) {
                  return DropdownMenuItem<String>(value: unit, child: Text(unit));
                }).toList(),
                onChanged: (value) {
                  setState(() { _toUnit = value!; });
                  _calculateConversion();
                },
              ),
            ],
          ),
          const SizedBox(height: 40),
          Text(
            '${_result.toStringAsFixed(4)} $_toUnit',
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue),
          ),
        ],
      ),
    );
  }
}