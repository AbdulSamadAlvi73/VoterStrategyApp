import 'package:flutter/material.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';

import '../../constant/design_const.dart';

class TextFieldLabel extends StatelessWidget {
  final String label;
  final bool isRequired;
  final String? buttonText;
  final VoidCallback? buttonOnTap;
  const TextFieldLabel(
      {super.key,
      required this.label,
      this.isRequired = false,
      this.buttonText,
      this.buttonOnTap});

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.labelMedium;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: RichText(
                text: TextSpan(children: [
                  TextSpan(
                    text: label,
                    style: 
                    Theme.of(context).textTheme.labelMedium
                    
                  ),
                  if (isRequired)
                    TextSpan(
                      text: ' *',
                      style: textStyle!.copyWith(
                        color: DesignConst.kPrimaryColor,
                      ),
                    ),
                ]),
              ),
            ),
            // if (buttonText != null)
            // HalalTextButton(
            //   label: buttonText!,
            //   onTap: buttonOnTap ?? () {},
            //   isUnderline: true,
            // ),
          ],
        ),
        const AddHeight(0.01),
      ],
    );
  }
}
