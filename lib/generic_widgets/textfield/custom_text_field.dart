import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:toastification/toastification.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/utlis/helper_functions.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/textfield/text_field_label.dart';

typedef TextFieldOnChangeCallBack = void Function(String text);
typedef TextFieldOnFieldSubmittedCallBack = void Function(String text);
typedef TextFieldOnTapCallBack = void Function();
typedef TextFieldOnEditingCallBack = void Function();
typedef TextFieldOnTapOutSideCallBack = void Function(PointerDownEvent a);

class CustomTextField extends StatefulWidget {
  final TextStyle? hintStyle;
  final TextStyle? labelstyle;
  final int? maxLines;
  final String hint;
  final VoidCallback? buttonOnTap;
  final String? buttonText;
  final String? label;
  final bool isSecure;
  final bool isEmail;
  final bool isPassword;
  final bool isPhoneNumber;
  final bool isConfirmPassword;
  final bool autoFocus;
  final String? countryCode;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool fillColorWhite;
  final bool isShowCursor;
  final bool removePrefixPadding;
  final bool isReadOnly;
  final TextInputType textInputType;
  final TextInputAction action;
  final String validationText;
  final bool isValidate;
  final TextEditingController textEditingController;
  final TextFieldOnChangeCallBack? onChanged;
  final InputBorder? border;
  final TextFieldOnFieldSubmittedCallBack? onFieldSubmittedCallBack;
  final TextFieldOnTapCallBack? onTapCallBack;
  final TextFieldOnEditingCallBack? onEditingCallBack;
  final TextFieldOnTapOutSideCallBack? onTapOutsideCallBack;
  final List<TextInputFormatter>? inputFormatters;
  final double prefixPadding;
  final bool showErrorBorder;
  final bool showFocusedBorder;
  final bool isRequired;
  final bool showShadow;
  final EdgeInsetsGeometry? contentPadding;
  final BoxConstraints? prefixBoxConstraints;

  const CustomTextField({
    super.key,
    this.maxLines = 1,
    this.prefixPadding = 16,
    required this.textEditingController,
    this.hint = '',
    this.buttonOnTap,
    this.prefixBoxConstraints,
    this.buttonText,
    this.label,
    this.isRequired = false,
    this.isSecure = false,
    this.isEmail = false,
    this.isPhoneNumber = false,
    this.autoFocus = false,
    this.showShadow = false,
    this.countryCode = "+1",
    this.isPassword = false,
    this.isConfirmPassword = false,
    this.onTapCallBack,
    this.onEditingCallBack,
    this.onTapOutsideCallBack,
    this.prefixIcon,
    this.suffixIcon,
    this.action = TextInputAction.next,
    this.isShowCursor = true,
    this.isReadOnly = false,
    this.onChanged,
    this.onFieldSubmittedCallBack,
    this.textInputType = TextInputType.text,
    this.validationText = 'This field is required.',
    this.fillColorWhite = false,
    this.isValidate = true,
    this.removePrefixPadding = false,
    this.inputFormatters,
    this.showErrorBorder = true,
    this.showFocusedBorder = true,
    this.contentPadding = EdgeInsets.zero,
    this.border, 
    this.labelstyle, this.hintStyle,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool isPasswordVisible = false;
  InputBorder _errorBorder(BuildContext context) {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: DesignConst.kTextFieldErrorColor,
        width: DataConst.kBorderHighThickness - 1,
      ),
    );
  }

  InputBorder _focusBorder(BuildContext context) {
    return UnderlineInputBorder(
      borderSide: BorderSide(color: DesignConst.kTextFieldBorderColor),
      borderRadius: BorderRadius.circular(DataConst.kHighBorderRadius),
    );
  }

  InputBorder _border(BuildContext context) {
    return UnderlineInputBorder(
      borderSide: BorderSide(color: DesignConst.kTextFieldBorderColor),
      borderRadius: BorderRadius.circular(DataConst.kHighBorderRadius),
    );
  }

  IconButton _showPassword() {
    if (isPasswordVisible) {
      return IconButton(
          onPressed: () {
            setState(() {
              isPasswordVisible = !isPasswordVisible;
            });
          },
          icon: Icon(Icons.visibility),
        );
    }
    return  IconButton(
          onPressed: () {
            setState(() {
              isPasswordVisible = !isPasswordVisible;
            });
          },
          icon: Icon(Icons.visibility_off),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.label != null)
          TextFieldLabel(
            style: widget.labelstyle,
            label: widget.label!,
            isRequired: widget.isRequired,
            buttonOnTap: widget.buttonOnTap,
            buttonText: widget.buttonText,
          ),
        SizedBox(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow:
                  widget.showShadow
                      ? [
                        BoxShadow(
                          color: Color(
                            0x40000000,
                          ), // #00000040 in Flutter (hex with opacity)
                          offset: Offset(0, 2), // 0px right, 2px down
                          blurRadius: 0.8, // blur radius
                          spreadRadius: 0, // no spread
                        ),
                      ]
                      : [],
            ),
            child: TextFormField(
              inputFormatters: widget.inputFormatters,
              autofocus: widget.autoFocus,
              onTap: widget.onTapCallBack,
              onEditingComplete: widget.onEditingCallBack,
              onTapOutside: widget.onTapOutsideCallBack,
              onFieldSubmitted: widget.onFieldSubmittedCallBack,
              textInputAction: widget.action,
              cursorColor: Colors.grey,
              validator: (value) {
                if (widget.isValidate) {
                  if (value == null || value.trim().isEmpty) {
                    HelperFunctions.showNotification(widget.validationText, type: ToastificationType.error);
                    // return widget.validationText;
                  } else if (widget.isEmail && value.trim().isNotEmpty) { 
                    final RegExp regex = RegExp(
                      r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,}$',
                      caseSensitive: false,
                      multiLine: false,
                    );
                    if (!regex.hasMatch(value.trim())) {
                      HelperFunctions.showNotification('Invalid email', type: ToastificationType.error);
                      // return 'Invalid email';
                    }
                  } else if (widget.isPassword && value.trim().isNotEmpty) {
                    // Check for at least one uppercase letter
                    final upperCaseRegex = RegExp(r'[A-Z]');
                    final lowerCaseRegex = RegExp(r'[a-z]');

                    // Check for at least one special character (non-alphanumeric)
                    final specialCharacterRegex = RegExp(
                      r'[!@#\$%^&*(),.?":{}|<>]',
                    );
                    // Check for at least one digit
                    final digitRegex = RegExp(r'[0-9]');

                    if (value.trim().length < 6) {
                      HelperFunctions.showNotification('Password minimum length is 6', type: ToastificationType.error);
                      // return 'Password minimum length is 6';
                    } else if (!upperCaseRegex.hasMatch(value.trim())) {
                      HelperFunctions.showNotification('Password must have at least one uppercase', type: ToastificationType.error);
                      // return 'Password must have at least one uppercase';
                    } else if (!lowerCaseRegex.hasMatch(value.trim())) {
                      HelperFunctions.showNotification('Password must have at least one lowercase', type: ToastificationType.error);
                      // return 'Password must have at least one lowercase';
                    } else if (!specialCharacterRegex.hasMatch(value.trim())) {
                      HelperFunctions.showNotification('Password must have at least one special character', type: ToastificationType.error);
                      // return 'Password must have at least one special character';
                    } else if (!digitRegex.hasMatch(value.trim())) {
                      HelperFunctions.showNotification('Password must have at least one number', type: ToastificationType.error);
                      // return 'Password must have at least one number';
                    }
                  } else if (widget.isPhoneNumber && value.trim().isNotEmpty) {
                    final RegExp numberRegExp = RegExp(r'^[0-9]*$');
                    if (!numberRegExp.hasMatch(value.trim())) {
                      HelperFunctions.showNotification('Invalid phone number', type: ToastificationType.error);
                      // return 'Invalid phone number';
                    } else if (widget.countryCode == "+1") {
                      if (value.trim().length != 11) {
                        HelperFunctions.showNotification('Phone number length must be 11', type: ToastificationType.error);
                        // return 'Phone number length must be 11';
                      }
                    } else if (widget.countryCode == "+92") {
                      if (value.trim().length != 10) {
                        HelperFunctions.showNotification('Phone number length must be 10', type: ToastificationType.error);
                        // return 'Phone number length must be 10';
                      }
                    } else if (widget.countryCode == "+966") {
                      if (value.trim().length != 7) {
                        HelperFunctions.showNotification('Phone number length must be 7', type: ToastificationType.error);
                        // return 'Phone number length must be 7';
                      }
                    }
                  }
                  return null;
                }
                return null;
              },
              maxLines: widget.maxLines,
              showCursor: widget.isShowCursor,
              textAlignVertical: widget.isPassword ? TextAlignVertical.center : null,
              autocorrect: false,
              controller: widget.textEditingController,
              readOnly: widget.isReadOnly,
              obscureText: widget.isPassword ? !isPasswordVisible : widget.isSecure,
              keyboardType: widget.textInputType,
              style: Theme.of(context).textTheme.displaySmall!.copyWith(
                color: DesignConst.kDarkTextColor,
              ),
              decoration: InputDecoration(
                counterText: '',
                isDense: false,
                filled: widget.fillColorWhite,
                prefix: Padding(
                  padding: EdgeInsets.only(left: widget.prefixPadding),
                ),
                fillColor:
                    widget.fillColorWhite
                        ? DesignConst.kTextFieldBorderColor
                        : Colors.white,
                contentPadding: widget.contentPadding,
                border: widget.border ?? _border(context),
                focusedErrorBorder: widget.border ?? _focusBorder(context),
                focusedBorder: widget.border ?? _focusBorder(context),
                errorBorder: widget.border ?? _errorBorder(context),
                enabledBorder: widget.border ?? _border(context),
                hintText: widget.hint,
                errorStyle: Theme.of(context).textTheme.labelSmall!.copyWith(
                  color: DesignConst.kTextFieldErrorColor,
                  letterSpacing: 0.6,
                ),
                errorMaxLines: 1,
                hintStyle: widget.hintStyle ?? Theme.of(context).textTheme.displaySmall!.copyWith(
                  color: DesignConst.kDarkTextColor,
                ),
                prefixIcon: widget.prefixIcon,
                prefixIconConstraints: widget.prefixBoxConstraints,
                suffixIcon:
                    widget.isPassword
                        ? _showPassword()
                        : widget.suffixIcon,
              ),
              onChanged:
                  (text) =>
                      widget.onChanged == null
                          ? () {}
                          : widget.onChanged!(text),
            ),
          ),
        ),
      ],
    );
  }
}
