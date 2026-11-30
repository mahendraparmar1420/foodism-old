import 'dart:math';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:external_path/external_path.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodism/chatModule/select_image.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import '../Constraint/color_constraint.dart';
import '../Constraint/string_constraint.dart';

class ChatUtils {
  ///Random Color for Profile
  static Color getRandomColor() =>
      Colors.primaries[Random().nextInt(Colors.primaries.length)];

  ///Select Image
  static Future selectImage({sourceType, isCrop,context}) async {

    File _pickedNewImage = File("");

    try {
      final ImagePicker _picker = ImagePicker();
      final pickedFile =
      await _picker.pickImage(source:  sourceType == "camera" ? ImageSource.camera : ImageSource.gallery, imageQuality: 100);
      // CroppedFile? _croppedFile = await ImageCropper().cropImage(
      //   sourcePath: pickedFile!.path,
      //   // compressFormat: ImageCompressFormat.png,
      //   // cropStyle: CropStyle.rectangle,
      //   // aspectRatioPresets: [
      //   //   CropAspectRatioPreset.square,
      //   //   CropAspectRatioPreset.ratio3x2,
      //   //   CropAspectRatioPreset.original,
      //   //   CropAspectRatioPreset.ratio4x3,
      //   //   CropAspectRatioPreset.ratio16x9
      //   // ],
      //   // uiSettings: [
      //   //   AndroidUiSettings(
      //   //       toolbarTitle: 'Image Preview',
      //   //       toolbarColor: AppColors.lightGrey,
      //   //       toolbarWidgetColor: Colors.black,
      //   //      hideBottomControls: true,
      //   //      showCropGrid: false,
      //   //       lockAspectRatio: true,
      //   //         cropGridColor: Colors.transparent,
      //   //      // initAspectRatio: CropAspectRatioPreset.ratio16x9
      //   //   ),
      //   //   IOSUiSettings(
      //   //     aspectRatioLockEnabled: true,
      //   //     aspectRatioLockDimensionSwapEnabled: true,
      //   //     title: 'Image Preview',
      //   //   //  minimumAspectRatio: 1 / 9,
      //   //     hidesNavigationBar: true,
      //   //     resetAspectRatioEnabled: false,
      //   //     rotateButtonsHidden: true,
      //   //     rotateClockwiseButtonHidden: true,
      //   //     aspectRatioPickerButtonHidden: true,
      //   //     resetButtonHidden: true,
      //   //     showCancelConfirmationDialog: false,
      //   //     showActivitySheetOnDone: false,
      //   //
      //   //   )
      //   // ],
      // );
      // if (!isCrop) {
      // //  _croppedFile = _imageFile;
      // }
      //
      // if (_croppedFile == null) {
      //   showMessage(StringConstraint.imageNotSelected);
      //   return;
      // }

      ///Check Image Size
      final _pickedNewImage = File(pickedFile!.path.toString());
      final bytes = _pickedNewImage.readAsBytesSync().lengthInBytes;
      final kb = bytes / 1024;
      final mb = kb / 1024;

      ///Image Bigger than 5mb
      if (mb > 5) {
        showMessage(StringConstraint.imageBigger);
        debugPrint("image bigger than 5 mb");
        return;
      }
      debugPrint(_pickedNewImage.path);
      return File(_pickedNewImage.path);

    //  return _croppedFile;
    } catch (e) {
      debugPrint(e.toString());
    }


    // //variables
    // final ImagePicker picker = ImagePicker();
    // File _pickedNewImage = File("");
    //Image Picker
    // try {
    //   XFile? _imageFile = await picker.pickImage(
    //       source:
    //       sourceType == "camera" ? ImageSource.camera : ImageSource.gallery,
    //       preferredCameraDevice: CameraDevice.front,
    //       imageQuality: 80);
    //
    //   if (_imageFile == null) {
    //       showMessage(StringConstraint.imageNotSelected);
    //   } else {
    //     dynamic _croppedFile;
    //     if (isCrop) {
    //      _croppedFile = await ImageCropper().cropImage(
    //         sourcePath: _imageFile.path,
    //         compressFormat: ImageCompressFormat.png,
    //         cropStyle: CropStyle.rectangle,
    //         aspectRatioPresets: [
    //           CropAspectRatioPreset.square,
    //           CropAspectRatioPreset.ratio3x2,
    //           CropAspectRatioPreset.original,
    //           CropAspectRatioPreset.ratio4x3,
    //           CropAspectRatioPreset.ratio16x9
    //         ],
    //         uiSettings: [
    //           AndroidUiSettings(
    //               toolbarTitle: 'Crop Your Image',
    //               toolbarColor: AppColors.lightGrey,
    //               toolbarWidgetColor: Colors.black,
    //               initAspectRatio: CropAspectRatioPreset.ratio16x9),
    //           IOSUiSettings(
    //             aspectRatioLockEnabled: false,
    //             aspectRatioLockDimensionSwapEnabled: false,
    //             title: 'Crop Your Image',
    //             minimumAspectRatio: 16 / 9,
    //             showCancelConfirmationDialog: true,
    //           )
    //         ],
    //       );
    //
    //       // _croppedFile = await ImageCropper().cropImage(
    //       //     sourcePath: _imageFile.path,
    //       //     aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
    //       //     compressFormat: ImageCompressFormat.png,
    //       //     cropStyle: CropStyle.rectangle,
    //       //     aspectRatioPresets: [
    //       //       CropAspectRatioPreset.square,
    //       //       CropAspectRatioPreset.original,
    //       //     ],
    //       //     uiSettings: [
    //       //       AndroidUiSettings(
    //       //         toolbarTitle:  "edit",
    //       //         toolbarColor: Colors.white,
    //       //         toolbarWidgetColor: Colors.blueGrey,
    //       //         lockAspectRatio: false,
    //       //       ),
    //       //       IOSUiSettings()
    //       //     ]);
    //     }
    //     if (!isCrop) {
    //       _croppedFile = _imageFile;
    //     }
    //
    //     if (_croppedFile == null) {
    //       showMessage(StringConstraint.imageNotSelected);
    //       return;
    //     }
    //
    //     ///Check Image Size
    //     final _pickedNewImage = File(_croppedFile.path);
    //     final bytes = _pickedNewImage.readAsBytesSync().lengthInBytes;
    //     final kb = bytes / 1024;
    //     final mb = kb / 1024;
    //
    //     ///Image Bigger than 5mb
    //     if (mb > 5) {
    //       showMessage(StringConstraint.imageBigger);
    //       debugPrint("image bigger than 5 mb");
    //       return;
    //     }
    //     debugPrint(_pickedNewImage.path);
    //     return File(_pickedNewImage.path);
    //   }
    // } catch (e) {
    //   //debugPrint(e.toString());
    //
    //   debugPrint("CCCCCCCCCCCCCCCC");
    // }
    // return ImagePath
    return File(_pickedNewImage.path);
  }

  ///Select File
  static Future selectFile(context, type) async {
    File file = File("");
    try {
      FilePickerResult? result;

      if (type == 'image') {
        result = await FilePicker.platform.pickFiles(type: FileType.media);
      } else {
        result = await FilePicker.platform.pickFiles(
          type: FileType.custom,
          allowedExtensions: [
            'jpg',
            'png',
            'jpeg',
            'mp4',
            'pdf',
            'doc',
            'docx',
            'HEIC',
            'heic',
            'MOV',
            'mov',
            'MP4',
            'PNG',
            'JPEG',
            'JPG'
            'PDF',
            'DOC',
            'DOCX',

          ],
        );
      }

      if (result == null) {
        showMessage(StringConstraint.fileNotSelected);
      } else {
        ///Check File Size
        file = File(result.files.single.path.toString());
        final bytes = file.readAsBytesSync().lengthInBytes;
        final kb = bytes / 1024;
        final mb = kb / 1024;

        ///Image Bigger than 20mb
        if (mb > 20) {
          showMessage(StringConstraint.videoBigger);
         // StringConstraint.imageBigger.showToast(context);
                 return;
        }
        debugPrint(file.path);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    //return ImagePath
    return File(file.path);
  }


  //
  // ///Select Image
  // static Future selectImage({sourceType, isCrop, context}) async {
  //   //variables
  //   final ImagePicker picker = ImagePicker();
  //   File _pickedNewImage = File("");
  //
  //   //Image Picker
  //   try {
  //     XFile? _imageFile = await picker.pickImage(
  //         source:
  //         sourceType == "camera" ? ImageSource.camera : ImageSource.gallery,
  //         preferredCameraDevice: CameraDevice.front,
  //         imageQuality: 80);
  //
  //     if (_imageFile == null) {
  //       StringConstraint.imageNotSelected.showToast(context);
  //
  //     } else {
  //       dynamic _croppedFile;
  //       if (isCrop) {
  //         _croppedFile = await ImageCropper().cropImage(
  //             sourcePath: _imageFile.path,
  //             aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
  //             compressFormat: ImageCompressFormat.png,
  //             cropStyle: CropStyle.rectangle,
  //             aspectRatioPresets: [
  //               CropAspectRatioPreset.square,
  //               CropAspectRatioPreset.original,
  //             ],
  //             uiSettings: [
  //               AndroidUiSettings(
  //                 toolbarTitle:  "edit",
  //                 toolbarColor: Colors.white,
  //                 toolbarWidgetColor: Colors.blueGrey,
  //                 lockAspectRatio: false,
  //               ),
  //               IOSUiSettings()
  //             ]);
  //       }
  //       if (!isCrop) {
  //         _croppedFile = _imageFile;
  //       }
  //
  //       if (_croppedFile == null) {
  //         StringConstraint.imageNotSelected.showToast(context);
  //         return;
  //       }
  //
  //       ///Check Image Size
  //       final _pickedNewImage = File(_croppedFile.path);
  //       final bytes = _pickedNewImage.readAsBytesSync().lengthInBytes;
  //       final kb = bytes / 1024;
  //       final mb = kb / 1024;
  //
  //       ///Image Bigger than 5mb
  //       if (mb > 5) {
  //         StringConstraint.imageBigger.showToast(context);
  //
  //         return;
  //       }
  //       debugPrint(_pickedNewImage.path);
  //       return File(_pickedNewImage.path);
  //     }
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   //return ImagePath
  //   return File(_pickedNewImage.path);
  // }
  //
  //
  // ///Select File
  // static Future selectFile(context, type) async {
  //   File file = File("");
  //   try {
  //     FilePickerResult? result;
  //
  //     if (type == 'image') {
  //       print("selected file if");
  //       result = await FilePicker.platform.pickFiles(type: FileType.media);
  //
  //     } else {
  //       print("selected file else");
  //
  //       result = await FilePicker.platform.pickFiles(
  //         type: FileType.custom,
  //         allowedExtensions: [
  //           'jpg',
  //           'png',
  //           'jpeg',
  //           'mp4',
  //           'pdf',
  //           'doc',
  //           'docx'
  //         ],
  //       );
  //     }
  //
  //     if (result == null) {
  //       StringConstraint.imageNotSelected.showToast(context);
  //
  //     } else {
  //       ///Check File Size
  //       file = File(result.files.single.path.toString());
  //       final bytes = file.readAsBytesSync().lengthInBytes;
  //       final kb = bytes / 1024;
  //       final mb = kb / 1024;
  //
  //       ///Image Bigger than 5mb
  //       if (mb > 5) {
  //         StringConstraint.imageBigger.showToast(context);
  //
  //         //showMessage(getTranslated(context, "imageBiggerThan5mb").toString());
  //         return;
  //       }
  //       debugPrint(file.path);
  //     }
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   //return ImagePath
  //   return File(file.path);
  // }

  ///Check File extensions
  static Future checkFileExtension(file) async {
    var format = file.toString().split(".").last;
    var type = '';
    if (format == "mp4" ||
        format == "mpeg" ||
        format == "quicktime" ||
        format == "x-ms-wmv" ||
        format == "ogg" ||
        format == "webm" ||
        format == "MP4" ||
        format == "MPEG" ||
        format == "WEBM" ||
        format == "mkv") {
      type = "video";
      return type;
    }
    if (format == "png" ||
        format == "jpg" ||
        format == "jpeg" ||
        format == "pjpeg" ||
        format == "x-png" ||
        format == "PNG" ||
        format == "JPG" ||
        format == "JPEG" ||
        format == "PJPEG" ||
        format == "gif") {
      type = "image";
      return type;
    }
    if (format == "doc" ||
        format == "docx" ||
        format == "docm" ||
        format == "dot" ||
        format == "ppt" ||
        format == "pptx" ||
        format == "DOC" ||
        format == "DOCX" ||
        format == "DOCM" ||
        format == "DOT" ||
        format == "PPT" ||
        format == "PPTX" ||
        format == "PPTM") {
      type = "doc";
      return type;
    }
    if (format == "pdf" || format == "PDF") {
      type = "pdf";
      return type;
    }
    return type;
  }

  ///Clipboard Copy
  static copyMessage(value) {
    Clipboard.setData(ClipboardData(text: "$value"));
  }


  ///Get Storage Permission
  static getStoragePermission() async {
    PermissionStatus permission = await Permission.storage.status;
    if (permission != PermissionStatus.granted &&
        permission != PermissionStatus.permanentlyDenied) {
      PermissionStatus permissionStatus = await Permission.storage.request();
      return permissionStatus;
    } else {
      return permission;
    }
  }

  ///Get Download Directory from Plugin
  static getDownloadDirectory() async {
    String downloadsDirectory = '';
    try {
      downloadsDirectory = await ExternalPath.getExternalStoragePublicDirectory(
          ExternalPath.DIRECTORY_DOWNLOADS);
    } on PlatformException {
      debugPrint('Could not get the downloads directory');
    }
    return File(downloadsDirectory);
  }
  ///Get Download Directory
  static downLoadDir() async {
    PermissionStatus permissionStatus = await ChatUtils.getStoragePermission();
    dynamic path;
    if (permissionStatus == PermissionStatus.granted) {
      path = await getDownloadDirectory();

      return path;
    } else {
      handleInvalidPermissions(permissionStatus);
    }
    return path;
  }


  ///Handle Invalid Permission
  static handleInvalidPermissions(PermissionStatus permissionStatus) {
    if (permissionStatus == PermissionStatus.denied) {
      //code
    } else if (permissionStatus == PermissionStatus.permanentlyDenied) {
      //code
    }
  }
  /// Create Directory
  static Future createDirectory() async {
    var filePath = await ChatUtils.downLoadDir();
    var imgDownloadCacheDir = Directory("${filePath.path}/Foodism");
    if (Platform.isAndroid) {
      await Directory(imgDownloadCacheDir.path).create(recursive: true);
    }
    return imgDownloadCacheDir;
  }

  ///Download Files
  static Future downloadFile(
      {imgUrl, fileType, isShare, required isOpen}) async {

    Dio dio = Dio();
    try {
      debugPrint(imgUrl);
      debugPrint(imgUrl.toString().split("-").last);
      dynamic path;
      var extension = '';
      if (fileType == "doc") {
        extension = "doc";
      }
      if (fileType == "pdf") {
        extension = "pdf";
      }
      if (fileType == "video") {
        extension = "mp4";
      }
      if (fileType == "image") {
        extension = "png";
      }
      if (Platform.isIOS) {
        var iosPath = await getApplicationDocumentsDirectory();

        path =
        "${iosPath.path}/Foodism${imgUrl.toString().split("-").last}.$extension";
      } else {
        var androidPath = await createDirectory();
        path =
        "${androidPath.path}/Foodism${imgUrl.toString().split("-").last}.$extension";
      }
      await dio
          .download(imgUrl, path, onReceiveProgress: (rec, total) {})
          .then((value) async {
        if (isShare == true) {
          Share.shareFiles(['$path']);
        }
        if (isOpen == true) {

          // showMessage("File Saved.");
          await OpenFilex.open(path);
        }
      });
    } catch (e) {
      debugPrint(e.toString());
    }
    debugPrint("Download completed");
  }
}
