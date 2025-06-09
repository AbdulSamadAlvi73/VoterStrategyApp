import 'package:flutter/material.dart';

import '../../../../../../generic_widgets/button/custom_button.dart';
import '../../../../../../generic_widgets/textfield/custom_text_field.dart';
import '../../../../../../routing/app_navigator.dart';
import '../../../../../../services/app_images.dart';
import '../../../../../../utlis/helper_widgets/add_height.dart';

class HighAccessUserProfileSettingScreen extends StatelessWidget {
  const HighAccessUserProfileSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
        TextEditingController nameController = TextEditingController();
    TextEditingController assignedAreaController = TextEditingController();
    TextEditingController roleController = TextEditingController();
    TextEditingController numberController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController languageController = TextEditingController();
    return Column(
      children: [
        Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(
              image: AssetImage(AppImages.image),
              fit: BoxFit.cover,
            ),
          ),
        ),
        AddHeight(0.02),
        Text(
          'Personal Details',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        AddHeight(0.01),
        Text(
          'Update your personal information',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Color(0xff61758A),
          ),
        ),
        AddHeight(0.02),
        CustomTextField(
          label: 'Full Name',
          labelstyle: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(width: 1, color: Color(0xffCCCCCC)),
            borderRadius: BorderRadius.circular(10),
          ),
          textInputType: TextInputType.text,
          textEditingController: nameController,
        ),
        AddHeight(0.02),
        CustomTextField(
          label: 'Phone Number',
          labelstyle: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(width: 1, color: Color(0xffCCCCCC)),
            borderRadius: BorderRadius.circular(10),
          ),
          textInputType: TextInputType.text,
          textEditingController: numberController,
        ),
        AddHeight(0.02),
        CustomTextField(
          label: 'Email',
          labelstyle: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(width: 1, color: Color(0xffCCCCCC)),
            borderRadius: BorderRadius.circular(10),
          ),
          textInputType: TextInputType.text,
          textEditingController: emailController,
        ),
        AddHeight(0.02),
        CustomTextField(
          label: 'Language',
          labelstyle: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(width: 1, color: Color(0xffCCCCCC)),
            borderRadius: BorderRadius.circular(10),
          ),
          textInputType: TextInputType.text,
          textEditingController: languageController,
        ),
        AddHeight(0.02),
        Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(
              image: AssetImage(AppImages.image),
              fit: BoxFit.cover,
            ),
          ),
        ),
        AddHeight(0.02),
        Text(
          'Constituency Info',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        AddHeight(0.01),
        Text(
          'View your constituency details',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Color(0xff61758A),
          ),
        ),
        AddHeight(0.02),
        CustomTextField(
          label: 'Role',
          labelstyle: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(width: 1, color: Color(0xffCCCCCC)),
            borderRadius: BorderRadius.circular(10),
          ),
          textInputType: TextInputType.text,
          textEditingController: roleController,
        ),
        AddHeight(0.02),
        CustomTextField(
          label: 'Assigned Area',
          labelstyle: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(width: 1, color: Color(0xffCCCCCC)),
            borderRadius: BorderRadius.circular(10),
          ),
          textInputType: TextInputType.text,
          textEditingController: assignedAreaController,
        ),
        AddHeight(0.04),
        Align(
          alignment: Alignment.center,
          child: CustomButton(
            title: 'Save Changes',
            onTap: () {
              AppNavigation.goBack();
            },
          ),
        ),
        AddHeight(0.04),
      ],
    );
  }
}
