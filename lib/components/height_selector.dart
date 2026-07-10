import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class HeightSelector extends StatefulWidget {
  final double value;
  final Function(double) onHeightChanged;

  const HeightSelector({
    super.key,
    required this.value,
    required this.onHeightChanged,
  });

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  //altura inicial

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            const Text("ALTURA", style: TextStyles.bodytext),
            Text(
              "${widget.value.toStringAsFixed(0)} cm.",
              style: TextStyles.numbertext,
            ),

            Slider(
              value: widget.value,
              onChanged: (newValue) {
                widget.onHeightChanged(newValue);
              },
              min: 50,
              max: 250,
              divisions: 200,
              activeColor: AppColors.primary,
              label: "${widget.value.toStringAsFixed(0)}cm",
            ),
          ],
        ),
      ),
    );
  }
}
