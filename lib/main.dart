import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My First App',
      home: Scaffold(
        appBar: AppBar(
          title: Text('My First App'),
          backgroundColor: Colors.amber,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Counter text
              Text(
                '$_counter',
                style: TextStyle(fontSize: 32),
              ),
              SizedBox(height: 40),
              // Grid kotak biru
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      KotakBiruFavorit(
                        warnaKotak: Colors.blue,
                        label: "Kotak 1",
                      ),
                      SizedBox(width: 20),
                      KotakBiruFavorit(
                        warnaKotak: Colors.lightBlue,
                        label: "Kotak 2",
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      KotakBiruFavorit(
                        warnaKotak: Colors.indigo,
                        label: "Kotak 3",
                      ),
                      SizedBox(width: 20),
                      KotakBiruFavorit(
                        warnaKotak: Colors.cyan,
                        label: "Kotak 4",
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _incrementCounter,
          backgroundColor: Colors.amber,
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}

class KotakBiruFavorit extends StatelessWidget {
  final Color warnaKotak;
  final String label;

  KotakBiruFavorit({required this.warnaKotak, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 120,
      decoration: BoxDecoration(
        color: warnaKotak,
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite,
            color: Colors.red,
            size: 40,
          ),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
