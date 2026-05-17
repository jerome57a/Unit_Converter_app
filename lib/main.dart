import 'package:flutter/material.dart';
import 'length_converter.dart';
import 'weight_converter.dart';
import 'temperature_converter.dart';

void main() {
  runApp(const UnitConverterApp());
}

class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unit Converter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ConverterHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ConverterHome extends StatefulWidget {
  const ConverterHome({super.key});

  @override
  State<ConverterHome> createState() => _ConverterHomeState();
}

class _ConverterHomeState extends State<ConverterHome> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Student Unit Converter'),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.straighten), text: 'Length'),
              Tab(icon: Icon(Icons.monitor_weight), text: 'Weight'),
              Tab(icon: Icon(Icons.thermostat), text: 'Temp'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            LengthConverter(),
            WeightConverter(),
            TemperatureConverter(),
          ],
        ),
      ),
    );
  }
}