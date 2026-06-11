import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class HeightSelector extends StatefulWidget {
  const HeightSelector({super.key});

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  double height = 170; //altura inicial

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundComponentSelected,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            const Text("ALTURA", style: TextStyles.bodytext),
            Text(
              "${height.toStringAsFixed(0)} cm.",
              style: TextStyle(
                color: Colors.black,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            Slider(
              value: height,
              onChanged: (newValue) {
                setState(() {
                  height = newValue;
                });
              },
              min: 50,
              max: 250,
              divisions: 200,
              activeColor: AppColors.primary,
              label: "$height",
            ),
          ],
        ),
      ),
    );
  }
}
