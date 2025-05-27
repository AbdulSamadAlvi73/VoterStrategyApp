import 'package:flutter/material.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

import '../../../../constant/data_const.dart';

class TileBox extends StatefulWidget {
  final String title;
  final VoidCallback onTap;
  final Widget? selectedleading;
  final Widget? unselectedLeadingIcon;
  const TileBox({super.key, required this.title, required this.onTap, this.selectedleading, this.unselectedLeadingIcon});

  @override
  State<TileBox> createState() => _TileBoxState();
}

class _TileBoxState extends State<TileBox> {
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
        width: width,
        decoration: BoxDecoration(
          color:!_isPressed
              ? Colors.transparent
              : DesignConst.kPrimaryColor,
              border: Border.all(
                color: Color(0xffCCCCCC),
                width: 1,
              ),
          borderRadius: BorderRadius.circular(DataConst.kLowBorderRadius),
        ),
        child: ListTile(
          leading: !_isPressed ? widget.unselectedLeadingIcon : widget.selectedleading,
          title: Text(
            widget.title,
            style:
                Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: !_isPressed ? DesignConst.kDarkTextColor : DesignConst.kLighyTextColor,
                ),
          ),
          trailing: Icon(Icons.keyboard_arrow_right_outlined, color: Color(0xffCCCCCC)),
        )
      ),
    );
  }
  }
