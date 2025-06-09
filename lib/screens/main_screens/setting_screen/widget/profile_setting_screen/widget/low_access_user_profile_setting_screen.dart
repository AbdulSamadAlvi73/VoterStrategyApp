import 'package:flutter/material.dart';

import '../../../../../../generic_widgets/button/custom_button.dart';
import '../../../../../../generic_widgets/textfield/custom_text_field.dart';
import '../../../../../../routing/app_navigator.dart';
import '../../../../../../services/app_images.dart';
import '../../../../../../utlis/helper_widgets/add_height.dart';

class LowAccessUserProfileSettingScreen extends StatelessWidget {
  const LowAccessUserProfileSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
        TextEditingController nameController = TextEditingController();
    TextEditingController assignedAreaController = TextEditingController();
    TextEditingController roleController = TextEditingController();
    TextEditingController numberController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
                  radius: 64,
                  backgroundImage: AssetImage(AppImages.image),
                ),
                AddHeight(0.02),
                Text(
                  'Sophia Carter',
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                AddHeight(0.01),
                Text(
                  'Edit profile',
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff61758A),
                  ),
                ),
                AddHeight(0.02),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'View Only',
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              AddHeight(0.02),
              CustomTextField(
                label: 'Name',
                labelstyle: Theme.of(context).textTheme.displayLarge!.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(width: 1, color: Color(0xffCCCCCC)),
                  borderRadius: BorderRadius.circular(10),
                ),
                isReadOnly: true,
                textInputType: TextInputType.text,
                textEditingController: nameController,
              ),
              AddHeight(0.02),
              CustomTextField(
                isReadOnly: true,
                label: 'Assigned Area',
                labelstyle: Theme.of(context).textTheme.displayLarge!.copyWith(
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
              AddHeight(0.02),
              CustomTextField(
                isReadOnly: true,
                label: 'Role',
                labelstyle: Theme.of(context).textTheme.displayLarge!.copyWith(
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
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Editable',
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              AddHeight(0.02),
              CustomTextField(
                label: 'Phone Number',
                labelstyle: Theme.of(context).textTheme.displayLarge!.copyWith(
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
                labelstyle: Theme.of(context).textTheme.displayLarge!.copyWith(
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
              AddHeight(0.04),
              CustomButton(
                title: 'Save Changes',
                onTap: () {
                  AppNavigation.goBack();
                },
              ),
              AddHeight(0.04),
      ],
    );
  }
}