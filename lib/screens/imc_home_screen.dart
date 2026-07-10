import 'package:flutter/material.dart';
import 'package:imc_calculator/components/gender_selector.dart';
import 'package:imc_calculator/components/height_selector.dart';
import 'package:imc_calculator/components/number_selector.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/buttons_styles.dart';
import 'package:imc_calculator/core/text_styles.dart';
import 'package:imc_calculator/screens/imc_result_screen.dart';

class ImcHomeScreen extends StatefulWidget {
  const ImcHomeScreen({super.key});

  @override
  State<ImcHomeScreen> createState() => _ImcHomeScreenState();
}

class _ImcHomeScreenState extends State<ImcHomeScreen> {
  int selectedAge = 20;
  int selectedWeight = 50;
  double selectedHeight = 170;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GenderSelector(),
        HeightSelector(
          value: selectedHeight,
          onHeightChanged: (newValue) {
            setState(() {
              selectedHeight = newValue;
            });
          },
        ),
        Row(
          children: [
            SizedBox(width: 15),
            Expanded(
              child: NumberSelector(
                title: "Peso",
                value: selectedWeight,
                onDecrement: () {
                  setState(() {
                    selectedWeight--;
                  });
                },
                onIncrement: () {
                  setState(() {
                    selectedWeight++;
                  });
                },
              ),
            ),

            SizedBox(width: 15),

            Expanded(
              child: NumberSelector(
                title: "edad",
                value: selectedAge,
                onDecrement: () {
                  setState(() {
                    selectedAge--;
                  });
                },
                onIncrement: () {
                  setState(() {
                    selectedAge++;
                  });
                },
              ),
            ),
            SizedBox(width: 15),
          ],
        ),

        Spacer(),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ImcResultScreen(
                      weight: selectedWeight,
                      height: selectedHeight,
                    ),
                  ),
                );
              },
              style: ButtonStyles.finalButtonStyle,
              child: Text("Calcular", style: TextStyles.numbertext),
            ),
          ),
        ),
      ],
    );
  }
}
