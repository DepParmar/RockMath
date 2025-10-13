import 'package:flutter/material.dart';
import 'dart:math';

class EMICalculatorPage extends StatefulWidget {
  const EMICalculatorPage({super.key});

  @override
  State<EMICalculatorPage> createState() => _EMICalculatorPageState();
}

class _EMICalculatorPageState extends State<EMICalculatorPage> {
  final TextEditingController _loanController = TextEditingController();
  final TextEditingController _rateController = TextEditingController();
  final TextEditingController _tenureController = TextEditingController();

  double _emi = 0;
  double _totalPayment = 0;
  double _totalInterest = 0;

  void _calculateEMI() {
    final loan = double.tryParse(_loanController.text) ?? 0;
    final rate = double.tryParse(_rateController.text) ?? 0;
    final tenure = double.tryParse(_tenureController.text) ?? 0;

    if (loan > 0 && rate > 0 && tenure > 0) {
      final monthlyRate = rate / 12 / 100;
      final emi = (loan * monthlyRate * pow(1 + monthlyRate, tenure)) /
          (pow(1 + monthlyRate, tenure) - 1);

      setState(() {
        _emi = emi;
        _totalPayment = emi * tenure;
        _totalInterest = _totalPayment - loan;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 248, 252),
      appBar: AppBar(
        title: const Text(
          "EMI Calculator",
          style: TextStyle(
            fontFamily: 'PlayfairDisplay',
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purpleAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildTextField("Loan Amount", _loanController, Icons.attach_money),
              const SizedBox(height: 16),
              _buildTextField("Annual Interest Rate (%)", _rateController, Icons.percent),
              const SizedBox(height: 16),
              _buildTextField("Tenure (Months)", _tenureController, Icons.calendar_month),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _calculateEMI,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Calculate",
                  style: TextStyle(
                    fontSize: 18,
                    fontFamily: "PlayfairDisplay",
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              if (_emi > 0) _buildResults(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      String label, TextEditingController controller, IconData icon) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: const TextStyle(color: Colors.black87),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: Colors.black54,
          fontFamily: "PlayfairDisplay",
        ),
        prefixIcon: Icon(icon, color: Colors.deepPurpleAccent),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.deepPurpleAccent),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.purpleAccent),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildResults() {
    return Column(
      children: [
        _resultCard("Monthly EMI", _emi.toStringAsFixed(2)),
        _resultCard("Total Interest", _totalInterest.toStringAsFixed(2)),
        _resultCard("Total Payment", _totalPayment.toStringAsFixed(2)),
      ],
    );
  }

  Widget _resultCard(String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.deepPurple, Colors.purpleAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontFamily: "PlayfairDisplay",
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontFamily: "PlayfairDisplay",
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
