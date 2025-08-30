import 'package:flutter/material.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

// ignore: must_be_immutable
class CustomRadioBox extends StatefulWidget {
  bool value;
  final String title;
  final TextStyle? style;
  final VoidCallback? onTap;
  final bool isUsedInHorizontal;
  CustomRadioBox({
    super.key,
    required this.value,
    this.style,
    required this.title,
    this.onTap, 
    this.isUsedInHorizontal = false, 
  });

  @override
  State<CustomRadioBox> createState() => _CustomRadioBoxState();
}

class _CustomRadioBoxState extends State<CustomRadioBox> {
  @override
  Widget build(BuildContext context) {
  double width = ScreenHelper.getScreenWidth(context);
    return SizedBox(
      width: widget.isUsedInHorizontal ? 100 : width * 0.9,
      child: ListTile(
        style: ListTileStyle.drawer,
        contentPadding: EdgeInsets.zero,
        leading: InkWell(
          onTap: widget.onTap ?? () {
            setState(() {
              widget.value = !widget.value;
            });
          },
          borderRadius: BorderRadius.circular(100),
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: widget.value ? DesignConst.kPrimaryColor : Color(0xff000000) ,
                width: 1,
              ),
            ),
            child: widget.value
                ? Center(
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color:  widget.value ? DesignConst.kPrimaryColor : Color(0xff000000),
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : null,
          ),
        ),
        title: Text(widget.title, style: widget.style ?? Theme.of(context).textTheme.displayMedium!.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: DesignConst.kDarkTextColor
        ),),
      ),
    );
  }
}