import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class GstCalculatorPage extends StatefulWidget {
  const GstCalculatorPage({super.key});

  @override
  State<GstCalculatorPage> createState() => _GstCalculatorPageState();
}

class _GstCalculatorPageState extends State<GstCalculatorPage> {
  final TextEditingController amountController = TextEditingController();
  final TextEditingController gstController = TextEditingController();

  double gstAmount = 0;
  double total = 0;

  final formatter = NumberFormat.decimalPattern("hi_IN");

  void _calculate() {
    double amount = double.tryParse(amountController.text.replaceAll(",", "")) ?? 0;
    double gst = double.tryParse(gstController.text) ?? 0;

    gstAmount = (amount * gst) / 100;
    total = amount + gstAmount;

    setState(() {});
  }

  void _clearAll() {
    amountController.clear();
    gstController.clear();
    gstAmount = 0;
    total = 0;
    setState(() {});
  }

  void _formatInput(TextEditingController controller) {
    String text = controller.text.replaceAll(",", "");
    if (text.isEmpty) return;
    final number = double.tryParse(text);
    if (number != null) {
      controller.value = TextEditingValue(
        text: formatter.format(number),
        selection: TextSelection.collapsed(offset: formatter.format(number).length),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 253, 250, 248),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange, Colors.orangeAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          "GST Calculator",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
            color: Colors.white,
            fontFamily: 'PlayfairDisplay',
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: _clearAll,
            tooltip: 'Clear All',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Amount Field
            TextField(
              controller: amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                labelText: "Enter Amount",
                border: OutlineInputBorder(),
              ),
              onChanged: (_) {
                _formatInput(amountController);
                _calculate();
              },
            ),
            const SizedBox(height: 20),

            // GST % Field
            TextField(
              controller: gstController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                labelText: "GST %",
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => _calculate(),
            ),
            const SizedBox(height: 30),

            // Results
            Card(
              color: Colors.grey[900],
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("GST Amount:", style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 255, 255, 255),
                        )),
                        Text(
                          formatter.format(gstAmount),
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.orange.shade400,
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Total:", style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 255, 255, 255),
                        )),
                        Text(
                          formatter.format(total),
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.greenAccent.shade400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
