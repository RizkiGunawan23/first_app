import 'package:flutter/material.dart';
import 'package:transparent_image/transparent_image.dart';

class ExpandedImage extends StatelessWidget {
  const ExpandedImage(this._diceValue, {super.key});

  final int _diceValue;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FadeInImage(
        placeholder: MemoryImage(kTransparentImage),
        image: AssetImage('assets/images/dice-$_diceValue.png'),
      ),
    );
  }
}
