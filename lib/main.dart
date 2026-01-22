import 'package:flutter/material.dart';

import 'gradient_container.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 21, 83, 50),
        ),
        body: const GradientContainer([
          Color.fromARGB(255, 230, 226, 177),
          Color.fromARGB(255, 199, 196, 160),
        ]),
      ),
      debugShowCheckedModeBanner: false,
    ),
  );
}
