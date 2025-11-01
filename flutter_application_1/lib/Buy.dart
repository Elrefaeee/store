import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Buy extends StatelessWidget {
  final Map<String, int> buttonStates;

  const Buy({super.key, required this.buttonStates});

  @override
  Widget build(BuildContext context) {
    final selectedKeys = buttonStates.keys.toList();

    final totalSum = buttonStates.values.fold(0, (sum, value) => sum + value);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Cart',
          style: GoogleFonts.fredoka(
            fontWeight: FontWeight.w900,
            fontSize: 30,
          ),
        ),
        leading: Padding(
          padding: const EdgeInsets.only(
              top: 10.0, left: 10),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        color: const Color(0xFFfdea3a),
        width: double.infinity,
        height: double.infinity,
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 50.0),
                child: ListView(
                  children: selectedKeys.map((key) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 50.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            key,
                            style: const TextStyle(fontSize: 17),
                          ),
                          const SizedBox(height: 2),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            Container(
              height: 200,
              width: double.infinity,
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Colors.black, // Border color
                    width: 5.0, // Border width
                  ),
                ),
              ),
              child:
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(
                  '\$$totalSum',
                  style: GoogleFonts.fredoka(
                    fontWeight: FontWeight.w900,
                    fontSize: 50,
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    shape: const RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.zero, // Removes the border radius
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30.0, vertical: 12.0),
                  ),
                  child: const Text('BUY'),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
