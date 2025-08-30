import 'package:flutter/material.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

class CustomButton extends StatefulWidget {
  final String title;
  final Color color;
  final VoidCallback onTap;
  final bool isCancle;
  final double setWidth;
  final TextStyle? style;
  
  const CustomButton({
    super.key,
    required this.title,
    this.style,
    this.isCancle = false,
    this.setWidth = 0.85,
    this.color = DesignConst.kPrimaryColor,
    required this.onTap,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _isPressed = false;
  @override
  Widget build(BuildContext context) {
    double width = ScreenHelper.getScreenWidth(context);

    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 100),
        padding: EdgeInsets.all(10),
        height: 45,
        width: width * widget.setWidth,
        decoration: BoxDecoration(
          color:
              widget.isCancle
              ? Colors.transparent
              : !_isPressed
              ? widget.color
              : widget.color.withOpacity(0.9),
              border: Border.all(
                color: widget.color,
                width: 1,
              ),
          borderRadius: BorderRadius.circular(DataConst.kLowBorderRadius),
        ),
        child: Center(
          child: Text(
            widget.title,
            style:
                widget.style ??
                Theme.of(context).textTheme.displayMedium!.copyWith(
                  color: DesignConst.kLighyTextColor,
                ),
          ),
        ),
      ),
    );
  }
}
