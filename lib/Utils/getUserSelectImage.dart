import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../Constraint/color_constraint.dart';



getUserSelectedImage(ImageSource imageSource) async {
  try {
    final ImagePicker _picker = ImagePicker();
    final pickedFile =
    await _picker.pickImage(source: imageSource, imageQuality: 100);
    CroppedFile? _croppedFile = await ImageCropper().cropImage(
      sourcePath: pickedFile!.path,
      // aspectRatio: const CropAspectRatio(ratioX: 1.5, ratioY: 1.5),
      compressFormat: ImageCompressFormat.png,
      cropStyle: CropStyle.rectangle,
      aspectRatioPresets: [
        CropAspectRatioPreset.ratio16x9,
      ],
      uiSettings: [
        AndroidUiSettings(
            toolbarTitle: 'Crop Your Image',
            toolbarColor: AppColors.lightGrey,
            toolbarWidgetColor: Colors.black,
            lockAspectRatio: true,
            initAspectRatio: CropAspectRatioPreset.ratio16x9)
      ],
    );
    return _croppedFile;
  } catch (e) {
    debugPrint(e.toString());
  }
}