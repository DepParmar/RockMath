import 'package:flutter/material.dart';

class UnitConverterPage extends StatefulWidget {
  const UnitConverterPage({super.key});

  @override
  State<UnitConverterPage> createState() => _UnitConverterPageState();
}

class _UnitConverterPageState extends State<UnitConverterPage> {
  // Categories with unit maps
  final Map<String, Map<String, double>> categories = {
    'Length': {
      'Meter': 1.0,
      'Kilometer': 1000.0,
      'Centimeter': 0.01,
      'Millimeter': 0.001,
      'Mile': 1609.34,
      'Yard': 0.9144,
      'Foot': 0.3048,
      'Inch': 0.0254,
    },
    'Weight': {
      'Kilogram': 1.0,
      'Gram': 0.001,
      'Milligram': 0.000001,
      'Pound': 0.453592,
      'Ounce': 0.0283495,
      'Ton': 1000.0,
    },
    'Area': {
      'Square Meter': 1.0,
      'Square Kilometer': 1000000.0,
      'Square Centimeter': 0.0001,
      'Square Millimeter': 0.000001,
      'Hectare': 10000.0,
      'Acre': 4046.86,
      'Square Foot': 0.092903,
      'Square Yard': 0.836127,
    },
    'Temperature': {
      'Celsius': 1.0,   // Special handling
      'Fahrenheit': 1.0,
      'Kelvin': 1.0,
    },
    'Time': {
      'Second': 1.0,
      'Minute': 60.0,
      'Hour': 3600.0,
      'Day': 86400.0,
    },
    'Speed': {
      'm/s': 1.0,
      'km/h': 0.277778,
      'mph': 0.44704,
      'knot': 0.514444,
    },
    'Volume': {
      'Liter': 1.0,
      'Milliliter': 0.001,
      'Cubic Meter': 1000.0,
      'Gallon': 3.78541,
      'Pint': 0.473176,
      'Cup': 0.24,
    },
  };

  String selectedCategory = 'Length';
  String fromUnit = 'Meter';
  String toUnit = 'Kilometer';
  double inputValue = 0.0;
  double result = 0.0;

  final TextEditingController _controller = TextEditingController();

  void convert() {
    if (selectedCategory == 'Temperature') {
      result = convertTemperature(inputValue, fromUnit, toUnit);
    } else {
      double fromValue = categories[selectedCategory]![fromUnit]!;
      double toValue = categories[selectedCategory]![toUnit]!;
      result = inputValue * (fromValue / toValue);
    }
    setState(() {});
  }

  double convertTemperature(double value, String from, String to) {
    double celsiusValue;

    // Convert from input unit to Celsius
    if (from == 'Celsius') {
      celsiusValue = value;
    } else if (from == 'Fahrenheit') {
      celsiusValue = (value - 32) * 5 / 9;
    } else {
      celsiusValue = value - 273.15; // Kelvin
    }

    // Convert from Celsius to target unit
    if (to == 'Celsius') {
      return celsiusValue;
    } else if (to == 'Fahrenheit') {
      return (celsiusValue * 9 / 5) + 32;
    } else {
      return celsiusValue + 273.15; // Kelvin
    }
  }

  @override
  Widget build(BuildContext context) {
    final units = categories[selectedCategory]!.keys.toList();

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 251, 255, 253),
      appBar: AppBar(
        title: const Text(
          "Unit Converter",
          style: TextStyle(
            fontFamily: 'PlayfairDisplay',
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal, Colors.tealAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Category Dropdown
            DropdownButton<String>(
              value: selectedCategory,
              isExpanded: true,
              items: categories.keys
                  .map((cat) => DropdownMenuItem(value: cat, child: Text(cat,
                    style: const TextStyle(color: Colors.black),)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                  fromUnit = categories[selectedCategory]!.keys.first;
                  toUnit = categories[selectedCategory]!.keys.last;
                  convert();
                });
              },
            ),
            const SizedBox(height: 20),

            // From Unit Dropdown
            DropdownButton<String>(
              value: fromUnit,
              isExpanded: true,
              items: units
                  .map((unit) =>
                      DropdownMenuItem(value: unit, child: Text(unit,
                        style: const TextStyle(color: Colors.black),)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  fromUnit = value!;
                  convert();
                });
              },
            ),
            const SizedBox(height: 10),

            // To Unit Dropdown
            DropdownButton<String>(
              value: toUnit,
              isExpanded: true,
              items: units
                  .map((unit) =>
                      DropdownMenuItem(value: unit, child: Text(unit,
                        style: const TextStyle(color: Colors.black),)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  toUnit = value!;
                  convert();
                });
              },
            ),
            const SizedBox(height: 20),

            // Input Field
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Enter Value",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              onChanged: (val) {
                inputValue = double.tryParse(val) ?? 0.0;
                convert();
              },
            ),
            const SizedBox(height: 20),

            // Result Display
            Text(
              "Result: $result $toUnit",
              style: const TextStyle(
                fontSize: 20, 
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                fontFamily: 'PlayfairDisplay',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
