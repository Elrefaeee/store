import 'package:flutter/material.dart';
import 'package:flutter_application_1/Buy.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shopping App',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Catalog'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final Map<String, int> entries = {
    'Code Smell': 20,
    'Control Flow': 22,
    'Interpreter': 21,
    'Recursion': 23,
    'Sprint': 19,
    'Heisenbug': 24,
    'Spaghetti': 20,
    'Hydra Code': 22,
    'Off-By-One': 22,
    'Scope': 23,
    'Callback': 21,
    'lebksi': 22
  };

  final List<int> colors = [
    0xFFf34235,
    0xFFe82661,
    0xFF9c27b0,
    0xFF6639b7,
    0xFF3f51b6,
    0xFF2b96f3,
    0xFF30aaf5,
    0xFF2fb2d4,
    0xFF249589,
    0xFF4ab050,
    0xFF4ab050,
    0xFF4ac050
  ];

  Map<String, bool> _buttonStates = {};
  Map<String, int> hold = {}; // Map to track held items with their values

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFfdea3a),
        title: Text(
          widget.title,
          style: GoogleFonts.fredoka(
            fontWeight: FontWeight.w900,
            fontSize: 30,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Buy(buttonStates: hold),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: entries.length,
        separatorBuilder: (BuildContext context, int index) =>
            const Divider(thickness: 0.5),
        itemBuilder: (BuildContext context, int index) {
          String key = entries.keys.elementAt(index);
          int value = entries[key] ?? 0;
          return Container(
            color: Colors.white,
            height: 65,
            child: ListTile(
              contentPadding: const EdgeInsets.only(left: 10, right: 30),
              leading: Icon(
                Icons.square,
                size: 60,
                color: Color(colors[index]),
              ),
              title: Text(key, style: const TextStyle(fontSize: 17)),
              subtitle: Text('$value\$'),
              trailing: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _buttonStates[key] = !(_buttonStates[key] ?? false);

                    if (_buttonStates[key]!) {
                      hold[key] = value; // Add item to hold with its value
                    } else {
                      hold.remove(key); // Remove item from hold
                    }

                    // Print current state for debugging
                    print('Button States: $_buttonStates');
                    print('Hold: $hold');
                  });
                },
                child: _buttonStates[key] == true
                    ? const Icon(Icons.check, color: Colors.grey)
                    : const Text('ADD'),
              ),
            ),
          );
        },
      ),
    );
  }
}
