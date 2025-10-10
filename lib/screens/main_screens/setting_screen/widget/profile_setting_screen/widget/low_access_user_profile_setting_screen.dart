import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/controller/profile_controller.dart';
import 'package:votestrategy/models/profile_model/user_model.dart';
import 'package:votestrategy/provider/profile_screen_provider.dart';
import 'package:votestrategy/services/image_service/app_images.dart';
import 'package:votestrategy/utlis/helper_functions.dart';

import '../../../../../../generic_widgets/button/custom_button.dart';
import '../../../../../../generic_widgets/textfield/custom_text_field.dart';
import '../../../../../../routing/app_navigator.dart';
import '../../../../../../utlis/helper_widgets/add_height.dart';

class LowAccessUserProfileSettingScreen extends StatelessWidget {
  final UserModel model;
  const LowAccessUserProfileSettingScreen({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController(
      text: model.username,
    );
    TextEditingController assignedAreaController = TextEditingController(
      text: model.constituency.name,
    );
    TextEditingController roleController = TextEditingController(text: "voter");
    TextEditingController numberController = TextEditingController(
      text: model.phone_number,
    );
    TextEditingController emailController = TextEditingController(
      text: model.email,
    );
    final get = Get.find<ProfileScreenProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Obx(() {
          if (get.profilPhoto.value != null) {
            return GestureDetector(
              onTap: () {
                get.takePhotoFromGallery();
              },
              child: CircleAvatar(
                radius: 64,
                backgroundImage: FileImage(File(get.profilPhoto.value!.path)),
              ),
            );
          }
          return GestureDetector(
            onTap: () {
              get.takePhotoFromGallery();
            },
            child: CircleAvatar(
              radius: 64,
              backgroundImage:
                  model.profile_pic.isEmpty
                      ? AssetImage(AppImages.noImageFound)
                      : NetworkImage(model.profile_pic),
            ),
          );
        }),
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
          isReadOnly: true,
          label: 'Name',
          labelstyle: Theme.of(context).textTheme.displayLarge!.copyWith(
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
          onTap: () async {
            await ProfileController.updateProfile(
              username: nameController.text,
              email: emailController.text,
              phoneNumber: numberController.text,
              constituencyId: model.constituency_id,
              profilePic:
                  get.profilPhoto.value != null
                      ? await HelperFunctions.xFileToBase64(
                        get.profilPhoto.value!,
                      )
                      : model.profile_pic,
            );
          },
        ),
        AddHeight(0.04),
      ],
    );
  }
}
