import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class MyCalculator extends StatefulWidget {
  const MyCalculator({super.key});

  @override
  State<MyCalculator> createState() => _MyCalculatorState();
}

class _MyCalculatorState extends State<MyCalculator> {
  String userInput = "";
  String result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  userInput,
                  style: const TextStyle(
                    fontSize: 40,
                    color: Colors.white70,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  result,
                  style: const TextStyle(
                    fontSize: 60,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              buildButtonRow(['AC', '%', 'DEL', '/']),
              buildButtonRow(['7', '8', '9', 'x']),
              buildButtonRow(['4', '5', '6', '-']),
              buildButtonRow(['1', '2', '3', '+']),
              buildButtonRow(['00', '0', '.', '=']),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildButtonRow(List<String> buttons) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: buttons.map((btnText) {
          Color bgColor = Colors.grey[350]!;
          Color textColor = Colors.black87;

          if (btnText == '/' ||
              btnText == 'x' ||
              btnText == '-' ||
              btnText == '+' ||
              btnText == '=') {
            bgColor = Colors.orange;
            textColor = Colors.white;
          } else if (btnText == 'AC' || btnText == 'DEL' || btnText == '%') {
            bgColor = Colors.grey;
            textColor = Colors.black;
          }

          return numberSymbolButton(bgColor, btnText, textColor);
        }).toList(),
      ),
    );
  }

  Widget numberSymbolButton(Color bgColor, String text, Color textColor) {
    return InkWell(
      onTap: () {
        setState(() {
          if (text == "AC") {
            userInput = "";
            result = "0";
          } else if (text == "DEL") {
            if (userInput.isNotEmpty) {
              userInput = userInput.substring(0, userInput.length - 1);
            }
          } else if (text == "=") {
            result = calculateResult();
            userInput = result;
          } else {
            userInput += text;
          }
        });
      },
      borderRadius: BorderRadius.circular(40),
      child: Container(
        height: 70,
        width: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: bgColor,
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }

  String calculateResult() {
    try {
      String finalInput = userInput.replaceAll('x', '*');
      Parser p = Parser();
      Expression exp = p.parse(finalInput);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      return eval.toString();
    } catch (e) {
      return "error";
    }
  }
}
