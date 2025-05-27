import 'package:flutter/material.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';

import '../../constant/design_const.dart';

class TextFieldLabel extends StatelessWidget {
  final String label;
  final bool isRequired;
  final String? buttonText;
  final VoidCallback? buttonOnTap;
  final TextStyle? style;
  const TextFieldLabel(
      {super.key,
      required this.label,
      this.isRequired = false,
      this.buttonText,
      this.buttonOnTap, 
      this.style});

  @override
  Widget build(BuildContext context) {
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
                    style ?? Theme.of(context).textTheme.labelMedium,
                    
                  ),
                  if (isRequired)
                    TextSpan(
                      text: ' *',
                      style:  Theme.of(context).textTheme.labelMedium!.copyWith(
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
