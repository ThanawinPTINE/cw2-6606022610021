import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String num1 = '';
  String num2 = '';
  String Operator = '';
  String showvalue = '0';
  double result = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Calculator")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(showvalue.toString(), style: TextStyle(fontSize: 40)),
              const SizedBox(height: 20),

              // ------------------- Row 7 8 9 + -------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        if (Operator.isEmpty) {
                          num1 += '7';
                          showvalue = num1;
                        } else {
                          num2 += '7';
                          showvalue = num2;
                        }
                      });
                    },
                    child: const Text('7', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 10),

                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        if (Operator.isEmpty) {
                          num1 += '8';
                          showvalue = num1;
                        } else {
                          num2 += '8';
                          showvalue = num2;
                        }
                      });
                    },
                    child: const Text('8', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 10),

                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        if (Operator.isEmpty) {
                          num1 += '9';
                          showvalue = num1;
                        } else {
                          num2 += '9';
                          showvalue = num2;
                        }
                      });
                    },
                    child: const Text('9', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 10),

                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        Operator = '+';
                      });
                    },
                    child: const Text('+', style: TextStyle(fontSize: 20)),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ------------------- Row 4 5 6 - -------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        if (Operator.isEmpty) {
                          num1 += '4';
                          showvalue = num1;
                        } else {
                          num2 += '4';
                          showvalue = num2;
                        }
                      });
                    },
                    child: const Text('4', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 10),

                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        if (Operator.isEmpty) {
                          num1 += '5';
                          showvalue = num1;
                        } else {
                          num2 += '5';
                          showvalue = num2;
                        }
                      });
                    },
                    child: const Text('5', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 10),

                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        if (Operator.isEmpty) {
                          num1 += '6';
                          showvalue = num1;
                        } else {
                          num2 += '6';
                          showvalue = num2;
                        }
                      });
                    },
                    child: const Text('6', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 10),

                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        Operator = '-';
                      });
                    },
                    child: const Text('-', style: TextStyle(fontSize: 20)),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ------------------- Row 1 2 3 * -------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        if (Operator.isEmpty) {
                          num1 += '1';
                          showvalue = num1;
                        } else {
                          num2 += '1';
                          showvalue = num2;
                        }
                      });
                    },
                    child: const Text('1', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 10),

                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        if (Operator.isEmpty) {
                          num1 += '2';
                          showvalue = num1;
                        } else {
                          num2 += '2';
                          showvalue = num2;
                        }
                      });
                    },
                    child: const Text('2', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 10),

                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        if (Operator.isEmpty) {
                          num1 += '3';
                          showvalue = num1;
                        } else {
                          num2 += '3';
                          showvalue = num2;
                        }
                      });
                    },
                    child: const Text('3', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 10),

                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        Operator = '*';
                      });
                    },
                    child: const Text('*', style: TextStyle(fontSize: 20)),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ------------------- Row C 0 = / -------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        num1 = '';
                        num2 = '';
                        Operator = '';
                        showvalue = '0';
                      });
                    },
                    child: const Text('C', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 10),

                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        if (Operator.isEmpty) {
                          num1 += '0';
                          showvalue = num1;
                        } else {
                          num2 += '0';
                          showvalue = num2;
                        }
                      });
                    },
                    child: const Text('0', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 10),

                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        if (num1 == "" || num2 == "") return;

                        if (Operator == "+") {
                          result = double.parse(num1) + double.parse(num2);
                        } else if (Operator == '-') {
                          result = double.parse(num1) - double.parse(num2);
                        } else if (Operator == '*') {
                          result = double.parse(num1) * double.parse(num2);
                        } else if (Operator == '/') {
                          if (num2 == "0") {
                            showvalue = "Error";
                            return;
                          }
                          result = double.parse(num1) / double.parse(num2);
                        }

                        showvalue = result.toString();
                        num1 = showvalue;
                        num2 = "";
                        Operator = "";
                      });
                    },
                    child: const Text('=', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 10),

                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        Operator = '/';
                      });
                    },
                    child: const Text('/', style: TextStyle(fontSize: 20)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
