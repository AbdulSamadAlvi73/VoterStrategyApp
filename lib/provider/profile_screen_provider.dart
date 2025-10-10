import 'package:get/get.dart';
import 'package:toastification/toastification.dart';
import 'package:votestrategy/controller/profile_controller.dart';
import 'package:votestrategy/models/profile_model/profile_model.dart';
import 'package:votestrategy/models/profile_model/user_model.dart';
import 'package:votestrategy/utlis/helper_functions.dart';
import 'package:image_picker/image_picker.dart';

import '../services/image_service/app_take_photo.dart';

class ProfileScreenProvider extends GetxController {
  ProfileController _controller = ProfileController();

  UserModel _user = UserModel();
  bool _isLoading = false;

  UserModel get user => _user;
  bool get isLoading => _isLoading;

  // Controller me
  var profilPhoto = Rx<XFile?>(null);


  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    _getProfileInformation();
  }

  Future<void> _getProfileInformation() async {
    _isLoading = true;
    update();
    try {
      ProfileModel profileInformation =
          await _controller.getProfileInformation();
      if (profileInformation.success) {
        _user = profileInformation.user;
      } else {
        HelperFunctions.showNotification(
          profileInformation.message,
          type: ToastificationType.error,
        );
      }
    } catch (e) {
      throw Exception(e);
    } finally {
      _isLoading = false;
      update();
    }
  }

  Future<void> takePhotoFromGallery() async {
    try {
      final XFile? image = await AppTakePhoto.takePhotoFromGallery();
      if (image == null) {
        HelperFunctions.showNotification(
          "failed to select file",
          type: ToastificationType.error,
        );
        return;
      }
      profilPhoto.value = image;
      update();
    } catch (e) {
      throw Exception(e);
    }
  }
}
