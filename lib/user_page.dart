import 'dart:math';

import 'package:flutter/material.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  late int _diceValue = 1;
  late int _diceValue2 = 1;
  late int _score1 = 0;
  late int _score2 = 0;
  List<String> diceImages = [
    'assets/images/dice-1.png',
    'assets/images/dice-2.png',
    'assets/images/dice-3.png',
    'assets/images/dice-4.png',
    'assets/images/dice-5.png',
    'assets/images/dice-6.png',
  ];
  String _diceImage = "assets/images/dice-1.png";
  String _diceImage2 = "assets/images/dice-1.png";

  void _rollDice() {
    setState(() {
      _diceValue = Random().nextInt(6) + 1;
      _diceValue2 = Random().nextInt(6) + 1;
      _diceImage = diceImages[_diceValue - 1];
      _diceImage2 = diceImages[_diceValue2 - 1];
      if (_diceValue > _diceValue2) {
        _score1++;
      } else {
        _score2++;
      }
      if (_score1 == 10 || _score2 == 10) {
        _showGameOverDialog();
      }
    });
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Game Over'),
          content: Text('Siz: $_score1\nBilgisayar: $_score2'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _resetGame();
              },
              child: const Text('Play Again'),
            ),
          ],
        );
      },
    );
  }

  void _resetGame() {
    setState(() {
      _score1 = 0;
      _score2 = 0;
      _diceValue = 1;
      _diceValue2 = 1;
      _diceImage = diceImages[0];
      _diceImage2 = diceImages[0];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Zar at'),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Text("Score: $_score1"),
                    Image.asset(_diceImage, width: 180),
                    Text('Zar at: $_diceValue'),
                  ],
                ),
                SizedBox(width: 20),
                Column(
                  children: [
                    Text("Score: $_score2"),
                    Image.asset(_diceImage2, width: 180),
                    Text('Zar at: $_diceValue2'),
                  ],
                ),
              ],
            ),
            ElevatedButton(
              onPressed: _rollDice,

              style: ElevatedButton.styleFrom(
                minimumSize: const Size(150, 40),
                backgroundColor: Colors.amber.shade300,
              ),
              child: const Text('At!'),
            ),
          ],
        ),
      ),
    );
  }
}
