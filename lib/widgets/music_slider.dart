import 'package:flutter/material.dart';

class MusicSlider extends StatelessWidget {

  final double value;
  final Function(double) onChanged;

  const MusicSlider({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {

    return Slider(
      value: value,
      min: 0,
      max: 100,
      activeColor: Colors.green,
      onChanged: onChanged,
    );
  }
}