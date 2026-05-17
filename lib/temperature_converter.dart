import 'package:flutter/material.dart';

class TemperatureConverter extends StatefulWidget {
  const TemperatureConverter({super.key});

  @override
  State<TemperatureConverter> createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  final List<String> _units = ['Celsius', 'Fahrenheit', 'Kelvin'];
  
  String _fromUnit = 'Celsius';
  String _toUnit = 'Fahrenheit';
  double _inputValue = 0.0;
  double _result = 0.0;

  void _calculateConversion() {
    double inCelsius = 0.0;
    
    // 1. Convert input to Celsius first
    switch (_fromUnit) {
      case 'Celsius': inCelsius = _inputValue; break;
      case 'Fahrenheit': inCelsius = (_inputValue - 32) * 5 / 9; break;
      case 'Kelvin': inCelsius = _inputValue - 273.15; break;
    }

    // 2. Convert from Celsius to target unit
    double output = 0.0;
    switch (_toUnit) {
      case 'Celsius': output = inCelsius; break;
      case 'Fahrenheit': output = (inCelsius * 9 / 5) + 32; break;
      case 'Kelvin': output = inCelsius + 273.15; break;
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
              labelText: 'Enter Temperature',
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
            '${_result.toStringAsFixed(2)} $_toUnit', // Formatted to 2 decimal places for temp
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue),
          ),
        ],
      ),
    );
  }
}