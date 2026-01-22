import 'package:flutter/material.dart';

import 'expanded_image.dart';

class DiceContainer extends StatelessWidget {
  const DiceContainer({
    super.key,
    required firstDiceValue,
    required secondDiceValue,
  }) : _firstDiceValue = firstDiceValue,
       _secondDiceValue = secondDiceValue;

  final int _firstDiceValue;
  final int _secondDiceValue;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ExpandedImage(_firstDiceValue),
        ExpandedImage(_secondDiceValue),
      ],
    );
  }
}
