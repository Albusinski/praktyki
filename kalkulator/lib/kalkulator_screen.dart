import 'package:flutter/material.dart';
import 'dart:math';

class KalkulatorScreen extends StatefulWidget {
  const KalkulatorScreen({super.key});

  @override
  State<KalkulatorScreen> createState() => _KalkulatorScreenState();
}

class _KalkulatorScreenState extends State<KalkulatorScreen> {
  String display = "0";
  String fNum = "";
  String operator = "";
  bool isOperatorPressed = false;

  double cleanNumber(String value) {
    return double.parse(
      value.replaceAll("≈", "").replaceAll("i", ""),
    );
  }

  bool isImaginary(String value) {
    return value.contains("i");
  }

  String formatResult(double value) {
    if (value % 1 == 0) {
      return value.toInt().toString();
    } else {
      return value.toString();
    }
  }

  void buttonPressed(String text) {
    setState(() {
      if (text == "AC") {
        display = "0";
        fNum = "";
        operator = "";
        isOperatorPressed = false;
      } else if (text == "⌫") {
        if (display.length > 1) {
          display = display.substring(0, display.length - 1);
        } else {
          display = "0";
        }
      } else if (text == "+" || text == "-" || text == "*" || text == "÷") {
        if (isOperatorPressed) {
          operator = text;
          display = "$fNum $operator";
          return;
        }

        fNum = display;
        operator = text;
        isOperatorPressed = true;
        display = "$fNum $operator";
      } else if (text == "%") {
        double current = cleanNumber(display);
        current = current / 100;
        display = formatResult(current);
      } else if (text == "√") {
        if (isImaginary(display)) {
          display = "Błąd.";
          return;
        }

        double number = cleanNumber(display);

        if (number >= 0) {
          double result = sqrt(number);

          if (result % 1 == 0) {
            display = result.toInt().toString();
          } else {
            display = "≈${result.toStringAsFixed(6)}";
          }
        } else {
          double result = sqrt(-number);

          if (result % 1 == 0) {
            display = "${result.toInt()}i";
          } else {
            display = "≈${result.toStringAsFixed(6)}i";
          }
        }

        fNum = "";
        operator = "";
        isOperatorPressed = false;
      } else if (text == "=") {
        if (fNum.isEmpty || operator.isEmpty) return;

        bool firstImag = isImaginary(fNum);
        bool secondImag = isImaginary(display);

        double num1 = cleanNumber(fNum);
        double num2 = cleanNumber(display);

        double result = 0;
        bool resultImag = false;

        switch (operator) {
          case "+":
            result = num1 + num2;
            resultImag = firstImag || secondImag;
            break;
          case "-":
            result = num1 - num2;
            resultImag = firstImag || secondImag;
            break;
          case "*":
            result = num1 * num2;
            if (firstImag && secondImag) {
              result = -result;
            } else if (firstImag || secondImag) {
              resultImag = true;
            }
            break;
          case "÷":
            if (num2 != 0) {
              result = num1 / num2;
              if (firstImag && secondImag) {
                resultImag = false;
              } else if (firstImag || secondImag) {
                resultImag = true;
              }
            } else {
              display = "Błąd.";
              return;
            }
            break;
        }

        display = formatResult(result);
        if (resultImag) {
          display += "i";
        }

        fNum = "";
        operator = "";
        isOperatorPressed = false;
      } else if (text == ".") {
        if (isOperatorPressed) {
          display = "0.";
          isOperatorPressed = false;
        } else if (!display.contains(".")) {
          display += ".";
        }
      } else {
        if (isOperatorPressed) {
          display = text;
          isOperatorPressed = false;
        } else if (display == "0") {
          display = text;
        } else {
          display += text;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final buttons = [
      "AC","⌫","√","÷",
      "7","8","9","*",
      "4","5","6","-",
      "1","2","3","+",
      "0",".","%","="
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [

            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.centerRight,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    display,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                  ),
                ),
              ),
            ),

            Container(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: buttons.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemBuilder: (context, index) {
                  final text = buttons[index];

                  const mainButtons = {"=", "⌫", "AC"};
                  const operatorButtons = {"+", "-", "*", "÷", "%", "√"};

                  bool isMain = mainButtons.contains(text);
                  bool isOperator = operatorButtons.contains(text);

                  Widget child = Text(
                    text,
                    style: const TextStyle(fontSize: 24),
                  );

                  if (isOperator) {
                    return FilledButton.tonal(
                      onPressed: () => buttonPressed(text),
                      child: child,
                    );
                  } else if (isMain) {
                    return FilledButton(
                      onPressed: () => buttonPressed(text),
                      child: child,
                    );
                  } else {
                    return ElevatedButton(
                      onPressed: () => buttonPressed(text),
                      child: child,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}