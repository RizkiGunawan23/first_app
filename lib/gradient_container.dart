import 'dart:math';

import 'package:first_app/dice_container.dart';
import 'package:flutter/material.dart';

class GradientContainer extends StatefulWidget {
  const GradientContainer(this._colors, {super.key});

  final List<Color> _colors;

  @override
  State<GradientContainer> createState() => _GradientContainerState();
}

class _GradientContainerState extends State<GradientContainer> {
  final _randomizer = Random();
  int? _firstDiceValue;
  int? _secondDiceValue;

  int _randomizeDiceValue() {
    return _randomizer.nextInt(6) + 1;
  }

  void _rollDice() {
    _firstDiceValue = _randomizeDiceValue();
    _secondDiceValue = _randomizeDiceValue();
  }

  @override
  void initState() {
    super.initState();

    _rollDice();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: widget._colors,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: .center,
          mainAxisSize: .min,
          spacing: 40.0,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30.0,
              ),
              child: DiceContainer(
                firstDiceValue: _firstDiceValue,
                secondDiceValue: _secondDiceValue,
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _rollDice();
                });
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: const Color.fromARGB(255, 35, 108, 93),
                elevation: 10.0,
                minimumSize: const Size(100.0, 100.0),
                shape: const CircleBorder(),
              ),
              child: const Text(
                'Roll!',
                style: TextStyle(fontSize: 30.0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
