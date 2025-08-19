import 'package:flutter/material.dart';

class Sayac extends StatefulWidget {
  const Sayac({super.key});
  @override
  State<Sayac> createState() => _SayacState();
}

class _SayacState extends State<Sayac> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  void _navigateToBack() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter'),
        backgroundColor: Color.fromARGB(255, 70, 108, 139),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(91, 70, 108, 139),
              Color.fromARGB(179, 138, 167, 241),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Counter: $_counter', style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: _incrementCounter,
                  child: Text('+'),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: _decrementCounter,
                  child: Text('-'),
                ),
              ],
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: _navigateToBack,

              style: ElevatedButton.styleFrom(minimumSize: Size(120, 60)),
              child: Text("Back"),
            ),
          ],
        ),
      ),
    );
  }
}
