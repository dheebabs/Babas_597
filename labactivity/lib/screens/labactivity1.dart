import 'package:flutter/material.dart';

class Labactivity1 extends StatefulWidget {
  const Labactivity1({super.key});

  @override
  State<Labactivity1> createState() => _HomepageState();
}

class _HomepageState extends State<Labactivity1> {
  String title = "Homepage";
  int counter = 0;
  TextEditingController number1 = TextEditingController();
  TextEditingController number2 = TextEditingController();
  double total = 0;

  @override
  void initState() {
    title = "Welcome to my Homepage";
    number1.text = "0";
    number2.text = "0";
    super.initState();
  }

  void handlebuttonClick() {
    setState(() {
      counter += 1;
    });
  }

  void handleAddition() {
    setState(() {
      total = double.parse(number1.text) + double.parse(number2.text);
    });
  }

  void handleSubtraction() {
    setState(() {
      total = double.parse(number1.text) - double.parse(number2.text);
    });
  }

  void handleMultiplication() {
    setState(() {
      total = double.parse(number1.text) * double.parse(number2.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Text(title)),
          Center(child: Text('$counter')),
          SizedBox(height: 20),
          TextField(controller: number1),
          SizedBox(height: 20),
          TextField(controller: number2),
          ElevatedButton(
            onPressed: () {
              handleAddition();
            },
            child: Text("Add Number"),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              handleSubtraction();
            },
            child: Text("Subtract Number"),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              handleMultiplication();
            },
            child: Text("Multiply Number"),
          ),
          SizedBox(height: 20),
          Text('Total: $total'),
        ],
      ),
    );
  }
}
