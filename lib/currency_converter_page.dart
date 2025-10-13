import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CurrencyConverterPage extends StatefulWidget {
  const CurrencyConverterPage({super.key});

  @override
  State<CurrencyConverterPage> createState() => _CurrencyConverterPageState();
}

class _CurrencyConverterPageState extends State<CurrencyConverterPage> {
  final TextEditingController _amountController = TextEditingController();

  String _fromCurrency = "USD";
  String _toCurrency = "INR";
  double _rate = 83.0; // Default (editable)
  double _convertedAmount = 0;
  bool _isLoading = false;
  DateTime? _lastUpdated;

  final List<String> _currencies = ["USD", "INR", "EUR", "GBP", "JPY", "CAD", "AUD", "CHF", "CNY", "SGD"];
  
  final Map<String, String> _currencyCountries = {
    "USD": "United States",
    "INR": "India",
    "EUR": "European Union",
    "GBP": "United Kingdom", 
    "JPY": "Japan",
    "CAD": "Canada",
    "AUD": "Australia",
    "CHF": "Switzerland",
    "CNY": "China",
    "SGD": "Singapore",
  };

  /// Fetch live exchange rate from API
  Future<void> _fetchRate() async {
    setState(() {
      _isLoading = true;
    });
    
    try {
      // Using a more reliable API endpoint
      final url = "https://api.exchangerate-api.com/v4/latest/$_fromCurrency";
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data["rates"] != null && data["rates"][_toCurrency] != null) {
          setState(() {
            _rate = (data["rates"][_toCurrency] as num).toDouble();
            _isLoading = false;
            _lastUpdated = DateTime.now();
          });
          _convert();
          _showSnackBar("Exchange rate updated successfully!");
        } else {
          setState(() {
            _isLoading = false;
          });
          _showSnackBar("Currency $_toCurrency not found");
        }
      } else {
        setState(() {
          _isLoading = false;
        });
        _showSnackBar("Failed to fetch exchange rate. Status: ${response.statusCode}");
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      debugPrint("Error fetching rates: $e");
      _showSnackBar("Network error. Using default rate.");
    }
  }

  void _showSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _convert() {
    double amount = double.tryParse(_amountController.text) ?? 0;
    setState(() {
      _convertedAmount = amount * _rate;
    });
  }

  @override
  void initState() {
    super.initState();
    _fetchRate(); // Load initial rate
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 244, 252, 246),
      appBar: AppBar(
        title: const Text(
          "Currency Converter",
          style: TextStyle(
            fontFamily: 'PlayfairDisplay',
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 255, 255, 255),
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
              colors: [Colors.green, Colors.greenAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          _isLoading
              ? const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  ),
                )
              : IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  onPressed: _fetchRate,
                  tooltip: "Refresh Rate",
                )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    value: _fromCurrency,
                    isExpanded: true,
                    items: _currencies
                        .map((e) => DropdownMenuItem(
                            value: e, 
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  e,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  _currencyCountries[e] ?? "",
                                  style: const TextStyle(
                                    color: Colors.black54,
                                    fontSize: 12,
                                    fontFamily: 'PlayfairDisplay',
                                  ),
                                ),
                              ],
                            )))
                        .toList(),
                    onChanged: (val) {
                      setState(() => _fromCurrency = val!);
                      _fetchRate();
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DropdownButton<String>(
                    value: _toCurrency,
                    isExpanded: true,
                    items: _currencies
                        .map((e) => DropdownMenuItem(
                            value: e, 
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  e,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  _currencyCountries[e] ?? "",
                                  style: const TextStyle(
                                    color: Colors.black54,
                                    fontSize: 12,
                                    fontFamily: 'PlayfairDisplay',
                                  ),
                                ),
                              ],
                            )))
                        .toList(),
                    onChanged: (val) {
                      setState(() => _toCurrency = val!);
                      _fetchRate();
                    },
                  ),
                ),
              ],
            ),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Enter amount"),
              onChanged: (_) => _convert(),
            ),
            const SizedBox(height: 20),
            Text(
              "Live Rate: 1 $_fromCurrency = ${_rate.toStringAsFixed(4)} $_toCurrency",
              style: const TextStyle(
                color: Color.fromARGB(255, 0, 0, 0),
                fontFamily: 'PlayfairDisplay',
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (_lastUpdated != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  "Last updated: ${_lastUpdated!.hour.toString().padLeft(2, '0')}:${_lastUpdated!.minute.toString().padLeft(2, '0')}",
                  style: const TextStyle(
                    color: Colors.black54,
                    fontFamily: 'PlayfairDisplay',
                    fontSize: 12,
                  ),
                ),
              ),
            const SizedBox(height: 20),
            Text(
              "Converted: ${_convertedAmount.toStringAsFixed(2)} $_toCurrency",
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
