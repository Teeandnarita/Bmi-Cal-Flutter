import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  static const String _title = 'Flutter BMI Cal';
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: _title,
      theme: ThemeData(
        // useMaterial3: false,
        primarySwatch: Colors.blue,
      ),
      home: const MyWidget(),
    );
  }
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  double _height = 170.0;
  int weight = 50;
  int age = 25;

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Scaffold(
            backgroundColor: Color(0xffe1e1e1),
            body: Center(
                child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  children: [
                    Text("BMI CALCULATOR"),
                    Spacer(),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: const Text('Male'),
                      ),
                    ),
                    const SizedBox(width: 10), // Optional gap between buttons
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: const Text('Female'),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Text("Height"),
                    Expanded(
                      child: Slider(
                        value: _height,
                        min: 100,
                        max: 220,
                        divisions:
                            120, // Critical: Label won't show without this
                        label: _height.round().toString(),
                        onChanged: (double newValue) {
                          setState(() {
                            _height =
                                newValue; // Updates the variable and label
                          });
                        },
                      ),
                    ),
                    Text("${_height.round()} cm"),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          const Text("WEIGHT"),
                          Text("$weight"),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TextButton(
                                  onPressed: () => setState(() => weight--),
                                  child: const Text("-")),
                              TextButton(
                                  onPressed: () => setState(() => weight++),
                                  child: const Text("+")),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          const Text("AGE"),
                          Text("$age"),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TextButton(
                                  onPressed: () => setState(() => age--),
                                  child: const Text("-")),
                              TextButton(
                                  onPressed: () => setState(() => age++),
                                  child: const Text("+")),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: const Text('CALCULATE'),
                      ),
                    ),
                  ],
                )
              ],
            ))));
  }
}
