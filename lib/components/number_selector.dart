import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class NumberSelector extends StatefulWidget {
  final String title;
  final int numero;

  const NumberSelector({super.key, required this.title, required this.numero});

  @override
  State<NumberSelector> createState() => _NumberSelectorState();
}

class _NumberSelectorState extends State<NumberSelector> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundComponent, borderRadius: BorderRadius.circular(16)
      ),
      
      child: Column(
        children: [
          Text(widget.title, style: TextStyles.bodytext),
          Text(widget.numero.toString()),
      
          Row(
            children: [
              IconButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(AppColors.primary),
                ),
                color: Colors.blue,
                onPressed: () {
                  setState(() {});
                },
                icon: Icon(Icons.remove),
              ),
              IconButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(AppColors.primary),
                ),
                color: Colors.blue,
                onPressed: () {
                  setState(() {});
                },
                icon: Icon(Icons.add),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
