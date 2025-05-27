import 'package:flutter/material.dart';
import 'package:votestrategy/constant/design_const.dart';

class ProgressBarList extends StatelessWidget {
  const ProgressBarList({super.key});

  final List<Map<String, dynamic>> blocks = const [
    {'label': 'Block A', 'progress': 0.6},
    {'label': 'Block B', 'progress': 0.4},
    {'label': 'Block C', 'progress': 0.7},
    {'label': 'Block D', 'progress': 0.9},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: blocks.map((block) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            children: [
              SizedBox(
                width: 70,
                child: Text(
                  block['label'],
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: DesignConst.kGreyTextColor
                  ),
                ),
              ),
              Expanded(
                child: Stack(
                  children: [
                    Container(
                      height: 30,
                      decoration: BoxDecoration(
                        color: Color(0xfff1f1f1),
                      ),
                    ),
                    FractionallySizedBox(
                      widthFactor: block['progress'],
                      child: Container(
                        height: 30,
                        decoration: BoxDecoration(
                          color: Color(0xff92278F),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}