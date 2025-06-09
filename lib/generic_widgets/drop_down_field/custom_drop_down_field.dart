import 'package:flutter/material.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';

typedef ObjectCallback = void Function(Object? value);

class CustomDropDownField extends StatelessWidget {
  final List items;
  final ObjectCallback onChanged;
  final String label;
  final Object? selectedItem;
  final String hintText;
  final TextStyle? hintStyle;
  final TextStyle? textStyle;
  const CustomDropDownField({
    super.key,
    required this.items,
    required this.onChanged,
    this.label = '',
    this.hintStyle,
    required this.selectedItem,
    required this.hintText, this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(label.isNotEmpty) ...[
        Text(
          label,
          style: textStyle ?? Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: DesignConst.kDropDownFieldLabelColor,
          ),
        ),
        AddHeight(0.008),
        ],
        DropdownButtonFormField(
          dropdownColor: DesignConst.kScreenBackgroundColor,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: hintStyle ?? Theme.of(context).textTheme.displayMedium!.copyWith(
              color: DesignConst.kDropDownFieldHintColor,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: 1,
                color: DesignConst.kDropDownFieldBorderColor,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(
                width: 1,
                color: DesignConst.kDropDownFieldBorderColor,
              ),
              borderRadius: BorderRadius.circular(10),
            ), 
          ),
          value: selectedItem,
          items:
              items
                  .map(
                    (item) => DropdownMenuItem(value: item, child: Text(item.toString())),
                  )
                  .toList(),
          onChanged: (value) {
            onChanged(value);
          },
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: DesignConst.kDropDownFieldArrowIconColor,
            size: 24,
          ),
          iconDisabledColor: Colors.grey,
        ),
      ],
    );
  }
}
