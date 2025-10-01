import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const RockmathApp());
}

class RockmathApp extends StatelessWidget {
  const RockmathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Rockmath",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.grey[850],
        primarySwatch: Colors.deepOrange,
        // NEW: "Playfair Display" for a classic, vintage, designer feel
        textTheme: GoogleFonts.playfairDisplayTextTheme(ThemeData.dark().textTheme),
      ),
      home: const RockmathPage(),
    );
  }
}

class RockmathPage extends StatefulWidget {
  const RockmathPage({super.key});

  @override
  State<RockmathPage> createState() => _RockmathPageState();
}

class _RockmathPageState extends State<RockmathPage> with TickerProviderStateMixin {
  List<TextEditingController> addControllers = [];
  List<TextEditingController> subControllers = [];
  
  List<FocusNode> addFocusNodes = [];
  List<FocusNode> subFocusNodes = [];

  double total = 0;
  final double maxLimit = 10000000;
  final formatter = NumberFormat.decimalPattern("hi_IN");

  final GlobalKey<AnimatedListState> _addListKey = GlobalKey<AnimatedListState>();
  final GlobalKey<AnimatedListState> _subListKey = GlobalKey<AnimatedListState>();

  @override
  void initState() {
    super.initState();
    _addRow(animated: false);
  }

  @override
  void dispose() {
    for (var controller in addControllers) {
      controller.dispose();
    }
    for (var controller in subControllers) {
      controller.dispose();
    }
    for (var focusNode in addFocusNodes) {
      focusNode.dispose();
    }
    for (var focusNode in subFocusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _addRow({bool animated = true}) {
    final addC = TextEditingController();
    final subC = TextEditingController();
    final addFN = FocusNode();
    final subFN = FocusNode();
    
    int index = addControllers.length;

    addControllers.add(addC);
    subControllers.add(subC);
    addFocusNodes.add(addFN);
    subFocusNodes.add(subFN);

    if (animated && mounted) {
      _addListKey.currentState?.insertItem(index);
      _subListKey.currentState?.insertItem(index);
    } else {
      setState(() {});
    }
  }

  void _deleteRowForClear(int index) {
    if (index < 0 || index >= addControllers.length) return;
    
    final removedAddController = addControllers[index];
    final removedSubController = subControllers[index];

    _addListKey.currentState?.removeItem(
      index,
      (context, animation) => _buildAddItem(context, animation, removedAddController, FocusNode()),
      duration: const Duration(milliseconds: 200),
    );

    _subListKey.currentState?.removeItem(
      index,
      (context, animation) => _buildSubItem(context, animation, removedSubController, FocusNode()),
      duration: const Duration(milliseconds: 200),
    );
  }

  void _clearAll() {
    for (int i = addControllers.length - 1; i >= 0; i--) {
        _deleteRowForClear(i);
    }

    for (var c in addControllers) c.dispose();
    for (var c in subControllers) c.dispose();
    for (var fn in addFocusNodes) fn.dispose();
    for (var fn in subFocusNodes) fn.dispose();
    
    addControllers.clear();
    subControllers.clear();
    addFocusNodes.clear();
    subFocusNodes.clear();

    setState(() {
      total = 0;
    });

    Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) _addRow(animated: false);
    });
  }

  void _calculate() {
    double sum = 0;
    for (int i = 0; i < addControllers.length; i++) {
      double add = double.tryParse(addControllers[i].text.replaceAll(",", "")) ?? 0;
      double sub = double.tryParse(subControllers[i].text.replaceAll(",", "")) ?? 0;

      if (add > maxLimit) {
        add = maxLimit;
        addControllers[i].text = formatter.format(maxLimit);
      }
      if (sub > maxLimit) {
        sub = maxLimit;
        subControllers[i].text = formatter.format(maxLimit);
      }
      sum += add - sub;
    }
    if (mounted) {
      setState(() {
        total = sum;
      });
    }

    if (_lastRowFilled()) {
      _addRow();
    }
  }

  bool _lastRowFilled() {
    if (addControllers.isEmpty) return false;
    final lastAdd = addControllers.last.text.trim();
    final lastSub = subControllers.last.text.trim();
    return lastAdd.isNotEmpty || lastSub.isNotEmpty;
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
  
  Widget _buildAddItem(
    BuildContext context,
    Animation<double> animation,
    TextEditingController controller,
    FocusNode focusNode, {
    void Function(String)? onSubmitted,
  }) {
    return SizeTransition(
      sizeFactor: animation,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          textAlign: TextAlign.center,
          decoration: const InputDecoration(
            hintText: "0",
            border: InputBorder.none,
            hintStyle: TextStyle(fontSize: 18),
          ),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          onChanged: (_) {
            _formatInput(controller);
            _calculate();
          },
          onSubmitted: onSubmitted,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }

  Widget _buildSubItem(
    BuildContext context,
    Animation<double> animation,
    TextEditingController controller,
    FocusNode focusNode, {
    void Function(String)? onSubmitted,
  }) {
    return SizeTransition(
      sizeFactor: animation,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          textAlign: TextAlign.center,
          decoration: const InputDecoration(
            hintText: "0",
            border: InputBorder.none,
            hintStyle: TextStyle(fontSize: 18),
          ),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          onChanged: (_) {
            _formatInput(controller);
            _calculate();
          },
          onSubmitted: onSubmitted,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
        
    final headerStyle = theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [const Color(0xFF8a0303), Colors.deepOrange.shade900],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Text(
          "ROCKMATH", 
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold, // Adjusted for better look with this font
            letterSpacing: 2, // Adjusted for better look with this font
            color: Colors.black,
            shadows: [
              Shadow(
                color: Colors.white.withOpacity(0.7),
                blurRadius: 3.0,
                offset: const Offset(0, 0),
              ),
            ],
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: _clearAll,
            tooltip: 'Clear All',
          ),
        ],
      ),
      body: Column(
        children: [
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(child: Center(child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text("+", style: headerStyle),
                ))),
                VerticalDivider(thickness: 1, color: theme.dividerColor),
                Expanded(child: Center(child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text("-", style: headerStyle),
                ))),
              ],
            ),
          ),
          Divider(thickness: 1, height: 1, color: theme.dividerColor),

          Expanded(
            child: Row(
              children: [
                // Add Column
                Expanded(
                  child: AnimatedList(
                    key: _addListKey,
                    initialItemCount: addControllers.length,
                    itemBuilder: (context, index, animation) {
                      return _buildAddItem(
                        context,
                        animation,
                        addControllers[index],
                        addFocusNodes[index],
                        onSubmitted: (_) {
                          if (index + 1 < addFocusNodes.length) {
                             FocusScope.of(context).requestFocus(addFocusNodes[index + 1]);
                          }
                        },
                      );
                    },
                  ),
                ),
                VerticalDivider(thickness: 1, width: 1, color: theme.dividerColor),
                // Subtract Column
                Expanded(
                  child: AnimatedList(
                    key: _subListKey,
                    initialItemCount: subControllers.length,
                    itemBuilder: (context, index, animation) {
                      return _buildSubItem(
                        context,
                        animation,
                        subControllers[index],
                        subFocusNodes[index],
                        onSubmitted: (_) {
                          if (index + 1 < subFocusNodes.length) {
                             FocusScope.of(context).requestFocus(subFocusNodes[index + 1]);
                          }
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Divider(thickness: 1, height: 1, color: theme.dividerColor),

          // FOOTER ROW (TOTAL)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total:",
                  style: theme.textTheme.headlineSmall,
                ),
                Text(
                  formatter.format(total),
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: total < 0 
                        ? Colors.red.shade400
                        : Colors.orange.shade400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}