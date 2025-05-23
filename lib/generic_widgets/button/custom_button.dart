import 'package:flutter/material.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

class CustomButton extends StatefulWidget {
  String title;
  Color color;
  VoidCallback onTap;
  CustomButton({
    super.key,
    required this.title,
    this.color = DesignConst.kPrimaryColor,
    required this.onTap
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _isPressed = false;
  @override
  Widget build(BuildContext context) {
    double height = ScreenHelper.getScreenHeight(context);
    double width = ScreenHelper.getScreenWidth(context);

    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 100),
        padding: EdgeInsets.all(16),
        height: 45,
        width: width * 0.85,
        child: Center(
          child: Text(widget.title, style: Theme.of(context).textTheme.displayMedium!.copyWith(
            color: DesignConst.kLighyTextColor,
          ),),
        ),
        decoration: BoxDecoration(
          color: !_isPressed ? DesignConst.kPrimaryColor : DesignConst.kPrimaryColor.withOpacity(0.9) ,
          borderRadius: BorderRadius.circular(DataConst.kLowBorderRadius),
        ),
      ),
    );
  }
}
