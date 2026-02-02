import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // for number-only input

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int count = 0;

  Color plusColor = Colors.green;
  Color minusColor = Colors.red;

  TextEditingController numberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,          // 🔵 Blue Color
        title: Text("Counter App"),            // Title
        centerTitle: true,                     // Center the title
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            // COUNT TEXT
            Text(
              count.toString(),
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 30),

            // + and - Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // MINUS
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (count > 0) count--;
                      minusColor = Colors.red.shade900;
                      plusColor = Colors.green;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: minusColor,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                  child: Text("-", style: TextStyle(fontSize: 25)),
                ),

                SizedBox(width: 20),

                // PLUS
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      count++;
                      plusColor = Colors.green.shade900;
                      minusColor = Colors.red;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: plusColor,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                  child: Text("+", style: TextStyle(fontSize: 25)),
                ),
              ],
            ),

            SizedBox(height: 30),

            // TEXTFIELD + SUBMIT BUTTON ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 150,
                  child: TextField(
                    controller: numberController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Enter number",
                    ),
                  ),
                ),

                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Submitted successfully")),
                    );
                  },
                  child: Text("Submit"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
