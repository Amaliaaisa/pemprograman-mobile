import 'package:flutter/material.dart';

class SliderItem extends StatelessWidget {
  final String title;
  final double value;
  final Function(double) onChanged;

  const SliderItem({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        Slider(
          min: 1,
          max: 5,
          value: value,
          divisions: 4,
          activeColor: Colors.lightBlue,
          label: value.toString(),
          onChanged: onChanged,
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}
