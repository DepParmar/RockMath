import 'package:flutter/material.dart';
import 'unit_converter_page.dart';
import 'currency_converter_page.dart';
import 'gst_calculator_page.dart';
import 'rockmath.dart';
import 'emi_calculator_page.dart';

void main() {
  runApp(RockMathApp());
}

class RockMathApp extends StatelessWidget {
  const RockMathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RockMath',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        primaryColor: Colors.indigo,
        scaffoldBackgroundColor: Colors.grey[50],
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            fontFamily: 'PlayfairDisplay',
            color: Colors.black87,
          ),
          bodyMedium: TextStyle(
            fontFamily: 'PlayfairDisplay',
            color: Colors.black87,
          ),
          titleLarge: TextStyle(
            fontFamily: 'PlayfairDisplay',
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    RockmathPage(),
    UnitConverterPage(),
    CurrencyConverterPage(),
    GstCalculatorPage(),
    EMICalculatorPage(),
  ];

  final List<BottomNavigationBarItem> _navItems = [
    const BottomNavigationBarItem(
      icon: Icon(Icons.calculate_outlined),
      activeIcon: Icon(Icons.calculate),
      label: 'Calculator',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.compare_arrows_outlined),
      activeIcon: Icon(Icons.compare_arrows),
      label: 'Units',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.currency_exchange_outlined),
      activeIcon: Icon(Icons.currency_exchange),
      label: 'Currency',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.receipt_long_outlined),
      activeIcon: Icon(Icons.receipt_long),
      label: 'GST',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.account_balance_wallet_outlined),
      activeIcon: Icon(Icons.account_balance_wallet),
      label: 'EMI',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.indigo, Colors.indigoAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.indigo.withValues(alpha: 0.2),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          selectedLabelStyle: const TextStyle(
            fontFamily: "PlayfairDisplay",
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
          unselectedLabelStyle: const TextStyle(
            fontFamily: "PlayfairDisplay",
            fontWeight: FontWeight.w400,
            fontSize: 10,
          ),
          items: _navItems,
        ),
      ),
    );
  }
}

class ToolItem {
  final String title;
  final IconData icon;
  final Widget page;

  ToolItem(this.title, this.icon, this.page);
}
