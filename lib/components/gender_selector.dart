import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class GenderSelector extends StatefulWidget {
  const GenderSelector({super.key});

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  String? selectedGender;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        //hombre
        Expanded(
          child: GestureDetector(
            onTap: () {setState(() {
              selectedGender = "hombre";
            });},
            child: Padding(
              padding: const EdgeInsets.only(top: 16,left: 16, right: 8,bottom: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: selectedGender == "hombre"
                      ? AppColors.backgroundComponentSelected
                      : AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Image.asset("assets/images/male.png", height: 150, width: 150),
                      SizedBox(height: 15),
                      Text("hombre".toUpperCase(), style: TextStyles.bodytext),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

        //mujer
        Expanded(
          child: GestureDetector(
            onTap: () {setState(() {
              selectedGender = "mujer";
            });},
            child: Padding(
              padding: const EdgeInsets.only(top: 16,left: 8, right: 16,bottom: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: selectedGender == "mujer"
                      ? AppColors.backgroundComponentSelected
                      : AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
              
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Image.asset("assets/images/female.png", height: 150, width: 150),
                      SizedBox(height: 12,),
                      Text("mujer".toUpperCase(), style: TextStyles.bodytext),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

      ],
    );
  }
}
