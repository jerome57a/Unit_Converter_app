import 'package:flutter/material.dart';

class LengthConverter extends StatefulWidget {
  const LengthConverter({super.key});

  @override
  State<LengthConverter> createState() => _LengthConverterState();
}

class _LengthConverterState extends State<LengthConverter> {
  // The available units for this tab
  final List<String> _units = ['Meters', 'Centimeters', 'Inches', 'Feet'];
  
  // Default starting values
  String _fromUnit = 'Meters';
  String _toUnit = 'Feet';
  double _inputValue = 0.0;
  double _result = 0.0;

  // The math logic
  void _calculateConversion() {
    double inMeters = 0.0;
    
    // 1. Convert whatever the input is into Meters first
    switch (_fromUnit) {
      case 'Meters': inMeters = _inputValue; break;
      case 'Centimeters': inMeters = _inputValue / 100; break;
      case 'Inches': inMeters = _inputValue * 0.0254; break;
      case 'Feet': inMeters = _inputValue * 0.3048; break;
    }

    // 2. Convert from Meters into the target unit
    double output = 0.0;
    switch (_toUnit) {
      case 'Meters': output = inMeters; break;
      case 'Centimeters': output = inMeters * 100; break;
      case 'Inches': output = inMeters / 0.0254; break;
      case 'Feet': output = inMeters / 0.3048; break;
    }

    // 3. Update the screen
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
          // Input Field
          TextField(
            decoration: const InputDecoration(
              labelText: 'Enter Value',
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
          
          // Dropdowns side-by-side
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
          
          // Result Display
          Text(
            '${_result.toStringAsFixed(4)} $_toUnit',
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue),
          ),
        ],
      ),
    );
  }
}