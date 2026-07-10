import 'dart:math';

import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/buttons_styles.dart';
import 'package:imc_calculator/core/text_styles.dart';

class ImcResultScreen extends StatelessWidget {
  final double height;
  final int weight;
  const ImcResultScreen({
    super.key,
    required this.weight,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: toolbarResult(),
      body: bodyResult(context),
    );
  }

  Padding bodyResult(BuildContext context) {
    double metersHeight = height / 100;
    double imcResult = weight / pow(metersHeight, 2);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Tu resultado es: ", style: TextStyles.titletext),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 32, bottom: 32),
              child: Container(
                width: double.infinity,

                decoration: BoxDecoration(
                  color: AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [
                    Text(
                      getTypeByImc(imcResult),
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        color: getColorByImc(imcResult),
                      ),
                      textAlign: TextAlign.center,
                    ),

                    Text(
                      imcResult.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 62,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      getDescriptionByImc(imcResult),
                      style: TextStyles.numbertext,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(
              style: ButtonStyles.finalButtonStyle,
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Finalizar", style: TextStyles.numbertext),
            ),
          ),
        ],
      ),
    );
  }

  AppBar toolbarResult() {
    return AppBar(
      title: Text("Resultado IMC"),
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
    );
  }

  Color getColorByImc(double imcResult) {
    return switch (imcResult) {
      < 18.5 => Colors.lightBlue, //IMC Bajo
      < 24.9 => Colors.green,

      < 29.99 => Colors.orange,
      _ => Colors.red,
    };
  }

  String getTypeByImc(double imcResult) {
    return switch (imcResult) {
      < 18.5 => "Bajo de peso",
      < 24.9 => "Peso optimo",

      < 29.99 => "Sobrepeso",
      _ => "Obesidad",
    };
  }

  String getDescriptionByImc(double imcResult) {
    return switch (imcResult) {
      < 18.5 => "tienes un peso muy bajo para tu altura",
      < 24.9 => "tienes un peso adecuado para tu alturaa",

      < 29.99 => "tuienes un peso algo elevado para tu altura",
      _ => "estas gordo jaja",
    };
  }
}
