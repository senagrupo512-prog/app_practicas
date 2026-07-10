import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class NumberSelector extends StatefulWidget {
  final String title;
  final int value;
  final Function() onIncrement;
  final Function() onDecrement;

  const NumberSelector({
    super.key,
    required this.title,
    required this.onIncrement,
    required this.value,
    required this.onDecrement,
  });

  @override
  State<NumberSelector> createState() => _NumberSelectorState();
}

class _NumberSelectorState extends State<NumberSelector> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: AppColors.backgroundComponent,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        children: [
          Text(widget.title.toUpperCase(), style: TextStyles.bodytext),
          Text(widget.value.toString(), style: TextStyles.numbertext),

          Row(
            children: [
              Spacer(),
              FloatingActionButton(
                heroTag: null,
                shape: CircleBorder(),
                backgroundColor: AppColors.primary,
                child: Icon(Icons.add, color: Colors.white),
                onPressed: () {
                  widget.onIncrement();
                },
              ),
              Spacer(),
              FloatingActionButton(
                heroTag: null,
                shape: CircleBorder(),
                backgroundColor: AppColors.primary,
                child: Icon(Icons.remove, color: Colors.white),
                onPressed: () {
                  widget.onDecrement();
                },
              ),
              Spacer(),
            ],
          ),
        ],
      ),
    );
  }
}
