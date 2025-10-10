import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/controller/profile_controller.dart';
import 'package:votestrategy/models/profile_model/user_model.dart';
import 'package:votestrategy/provider/profile_screen_provider.dart';

import '../../../../../../generic_widgets/button/custom_button.dart';
import '../../../../../../generic_widgets/textfield/custom_text_field.dart';
import '../../../../../../services/image_service/app_images.dart';
import '../../../../../../utlis/helper_functions.dart';
import '../../../../../../utlis/helper_widgets/add_height.dart';

class HighAccessUserProfileSettingScreen extends StatelessWidget {
  final UserModel model;
  const HighAccessUserProfileSettingScreen({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController(text: model.username);
    TextEditingController assignedAreaController = TextEditingController(text: model.constituency.name);
    TextEditingController roleController = TextEditingController(text: "canvas");
    TextEditingController numberController = TextEditingController(text: model.phone_number);
    TextEditingController emailController = TextEditingController(text: model.email);
    TextEditingController languageController = TextEditingController(text: "english");
    final get = Get.find<ProfileScreenProvider>();
    return Column(
      children: [
        Obx(() {
          if(get.profilPhoto.value != null){
            return GestureDetector(
              onTap: (){
                get.takePhotoFromGallery();
              },
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: FileImage(File(get.profilPhoto.value!.path)),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            );
          }
            return GestureDetector(
              onTap: (){
                get.takePhotoFromGallery();
              },
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: 
                  model.profile_pic.isEmpty
                      ? AssetImage(AppImages.noImageFound)
                      : NetworkImage(model.profile_pic),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            );
          }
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
          isReadOnly: true,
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
            onTap: () async{
              ProfileController.updateProfile(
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
        ),
        AddHeight(0.04),
      ],
    );
  }
}
