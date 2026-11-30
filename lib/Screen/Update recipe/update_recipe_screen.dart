/// update recipe
import 'dart:io';

import 'package:better_video_player/better_video_player.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:foodism/Constraint/color_constraint.dart';
import 'package:foodism/Constraint/component_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import 'package:foodism/Screen/Add%20Recipe/model/bloc/add_recipe_bloc.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/state/recipe_detailed_state.dart';
import 'package:foodism/Screen/Home_screen/model.dart';
import 'package:foodism/Utils/app_utils.dart';
import 'package:foodism/Utils/getDishType.dart';
import 'package:foodism/Utils/get_cuisine_Type.dart';
import 'package:foodism/Utils/get_unit_type.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import '../../../Utils/serving_type_name.dart';
import '../../Constraint/api_message_string_constants.dart';
import '../../Constraint/font_constraint.dart';
import '../../Constraint/get_user_data.dart';
import '../../Constraint/image_constraint.dart';
import '../../Constraint/shared_preferences_constraint.dart';
import '../../Utils/betterVideo_network.dart';
import '../../Utils/bottomNavigationController.dart';
import '../../Utils/bottomsheet_header.dart';
import '../../Utils/buildRedButton.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/getLanguageName.dart';
import '../../Utils/get_dietCategory.dart';
import '../../Utils/noLeadingSpaceFormatter.dart';
import '../../Utils/showImage.dart';
import '../../Utils/tab_controller.dart';
import '../../internet_checker.dart';
import '../../main.dart';
import '../Add Recipe/Helper/brandDetailListView.dart';
import '../Add Recipe/model/bloc/upload_image_bloc.dart';
import '../Add Recipe/model/entity/add_recipe_responce.dart';
import '../Add Recipe/model/entity/upload_image_response.dart';
import '../Add Recipe/model/upload_file.dart';
import '../Home_screen/Filter/model/bloc/unit_bloc.dart';
import '../Home_screen/Filter/model/entity/cuisine_preference_response.dart';
import '../Home_screen/Filter/model/entity/diet_category_response.dart';
import '../Home_screen/Filter/model/entity/dish_type_response.dart';
import '../Home_screen/Filter/model/entity/unit_response.dart';
import '../Home_screen/Recipes/model/bloc/recipe_detailed_bloc.dart';
import '../Home_screen/Recipes/model/entity/recipe_detailed_response.dart';
import '../Main Display/main_home.dart';

class UpdateRecipe extends StatefulWidget {
  const UpdateRecipe(
      {Key? key,
      required this.type,
      required this.recipeName,
      required this.recipeId})
      : super(key: key);

  final String type;
  final String recipeName;
  final String recipeId;

  @override
  State<UpdateRecipe> createState() => _UpdateRecipeState();
}

class _UpdateRecipeState extends State<UpdateRecipe> {
  GlobalKey<FormState> formGlobalKey = GlobalKey<FormState>();
  TextEditingController recipeNameController = TextEditingController();
  TextEditingController recipeDescriptionController = TextEditingController();
  TextEditingController portionQuantityController = TextEditingController();
  TextEditingController videoDescriptionController = TextEditingController();
  TextEditingController finalNoteController = TextEditingController();
  FilePickerResult? result;
  String videoUrl = '';
  int selectedIndex = 0;
  bool check = false;
  List<RecipeBrands> brandController = [];
  List<TextEditingController> brandsForRecipeController =
      <TextEditingController>[];
  List<TextEditingController> utensilsController = <TextEditingController>[];
  List<Ingredients> ingredientsList = [];
  List<TextEditingController> quantityController = <TextEditingController>[];
  List<TextEditingController> ingredientsController = <TextEditingController>[];

  List<String> utensilsList = [];
  List<String> brandForRecipeList = [];
  List<String> ingredientQty = [];
  List<String> ingredientUnit = [];
  List<String> ingredientIngredient = [];
  List<String> recipeStepList = [];
  String videoDesc = "";
  List<String> recipesListImage = [];

  List<RecipeSteps> recipeStep = [];
  List<RecipeStep> recipeListStep = [];
  String recipeCoverImage = "";
  String imageName = "";
  String videoName = "";
  File? fileImage;
  String selectedDietCategory = "";
  String selectedDietCategoryId = "";
  String selectedPortionQuantity = "";
  String portionId = "";
  int heightValue = 0;

  int preparationTime = 0;
  int preparationHrs = 0;
  int preparationMin = 0;

  int cookingTime = 0;
  int cookingTimeHrs = 0;
  int cookingTimeMin = 0;

  int bakingTime = 0;
  int bakingTimeHrs = 0;
  int bakingTimeMin = 0;

  int restingTime = 0;
  int restingTimeHrs = 0;
  int restingTimeMin = 0;

  String dishTypee = "";
  String dishTypeId = "";
  String cuisineTypee = "";

  String cuisineTypeId = "";

  int indexCircular = 0;

  late Size size;

  bool stepImageUploaded = false;
  bool coverImageUploaded = false;
  bool videoUploaded = false;

  bool uploadVideo = false;
  late final BetterVideoPlayerController controller;

  AddRecipeBloc addRecipeBloc = AddRecipeBloc();
  AddRecipeData addRecipeData = AddRecipeData();
  UploadImageBloc uploadImageBloc = UploadImageBloc();
  UploadImageData uploadImageData = UploadImageData();
  RecipeDetailed recipeDetailed = RecipeDetailed();
  final RecipeDetailedBloc recipeDetailedBloc = RecipeDetailedBloc();
  UnitBloc unitBloc = UnitBloc();
  String? base64string;
  Uint8List? decodedbytes;

  @override
  void initState() {
    super.initState();
    StringListConstraint.unitListType.clear();
    listenUpdateRecipe();
    getDataForDetailedRecipe();
    controller = BetterVideoPlayerController();
  }

  var source;

  resetPlayer() async {
    source = await BetterVideoPlayerDataSource(
      BetterVideoPlayerDataSourceType.network,
      // "${StringConstraint.s3ImageURL}/users/312/recipes/videos/mixkit-ingredients-for-a-healthy-breakfast-3795-medium.mp4",
      "${StringConstraint.s3ImageURL}/$videoUrl",
    );
    print("aaaaaaaaaaaaaaaaaaaaaaaaaa${StringConstraint.s3ImageURL}/$videoUrl");
    controller.addListener(() {
      setState(() {});
    });
    controller.start();
  }

  getDataForDetailedRecipe() {
    recipeDetailedBloc.recipeDetailedDs(url: widget.recipeId);
    listenForDetailedRecipe();
  }

  listenForDetailedRecipe() {
    recipeDetailedBloc.detailedState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          recipeDetailed = value.data!.data!;

          recipeNameController.text = recipeDetailed.name!;

          ///Cover image
          recipeCoverImage = recipeDetailed.coverPhoto == null
              ? ""
              : "${recipeDetailed.coverPhoto![0] == "/" ? recipeDetailed.coverPhoto!.substring(1, recipeDetailed.coverPhoto!.length) : recipeDetailed.coverPhoto}";
          recipeDescriptionController.text = recipeDetailed.description == null
              ? ""
              : recipeDetailed.description!;
          finalNoteController.text =
              recipeDetailed.notes == null ? "" : recipeDetailed.notes!;
          selectedPortionQuantity =
              "${recipeDetailed.portionQty!.toString() == "0" ? "" : recipeDetailed.portionQty!.toString()} ${servingType(recipeDetailed.portionType!)}";
          selectedDietCategory =
              " ${dietCategory(recipeDetailed.dietCategory!)}";
          selectedDietCategoryId = recipeDetailed.dietCategory!.toString();

          preparationTime = recipeDetailed.cookingTime!.preparationTime!;
          cookingTime = recipeDetailed.cookingTime!.cookingTime!;
          bakingTime = recipeDetailed.cookingTime!.bakingTime!;
          restingTime = recipeDetailed.cookingTime!.restingTime!;

          ///ingredients

          if (recipeDetailed.ingredient!.length <= 3) {
            for (int i = 0; i < recipeDetailed.ingredient!.length; i++) {
              print(
                  "recipe ingredient is ${recipeDetailed.ingredient!.length}");
              ingredientsList.add(Ingredients(
                  ingredients: recipeDetailed.ingredient![i].ingredient,
                  unitList: UnitList(
                      id: recipeDetailed.ingredient![i].unitId,
                      name: unitType(recipeDetailed.ingredient![i].unitId!)),
                  quantity: recipeDetailed.ingredient![i].qty!.toString()));
            }
          } else {
            setState(() {});
          }
          portionQuantityController.text = recipeDetailed.portionQty.toString() == "0" ? "" : recipeDetailed.portionQty.toString();
          portionId = recipeDetailed.portionType.toString();
          // StringListConstraint.servingTypeList=servingType(recipeDetailed.portionType!);

          ///serving type slider
          final int index1 = StringListConstraint.servingTypeList.indexWhere(
              (element) => element.id == recipeDetailed.portionType);
          heightValue = index1;

          // print(
          //     "QWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQWQ$heightValue");
          // print(recipeDetailed.portionType);

          ///utensils
          if (recipeDetailed.utensil!.isEmpty) {
            utensilsController.add(new TextEditingController());
          } else {
            for (int i = 0; i < recipeDetailed.utensil!.length; i++) {
              utensilsController
                  .add(TextEditingController(text: recipeDetailed.utensil![i]));
            }
          }

          dishTypeId = recipeDetailed.dishType!.toInt().toString();
          dishTypee = dishType(recipeDetailed.dishType!.toInt()).toString();
          cuisineTypeId = recipeDetailed.cuisineType!.toInt().toString();
          cuisineTypee =
              cuisineType(recipeDetailed.cuisineType!.toInt()).toString();

          ///Recipe steps
          if (widget.type == "Written") {
            for (int i = 0; i < recipeDetailed.recipeStep!.length; i++) {
              // print("recipe step image is ${recipeDetailed.recipeStep![i].file.toString().split("/").last}");
              // print("without split is ${recipeDetailed.recipeStep![i].file.toString()}");
              recipeStep.add(RecipeSteps(
                  image:
                      //recipeDetailed.recipeStep![i].file.toString().split("/").last,
                      recipeDetailed.recipeStep![i].file
                                  .toString()
                                  .toString() ==
                              "null"
                          ? ""
                          : recipeDetailed.recipeStep![i].file.toString(),
                  //"users/${getUserId()}/recipes/" + recipeDetailed.recipeStep![i].file.toString().split("/").last,
                  details: TextEditingController(
                      text: recipeDetailed.recipeStep![i].description
                                  .toString() ==
                              "null"
                          ? ""
                          : recipeDetailed.recipeStep![i].description
                              .toString()),
                  scrollController: ScrollController()));
            }
            // }
            // recipeStep.add( RecipeSteps(
            //     details: TextEditingController(),
            //     image: "",
            //     scrollController: ScrollController()));
          }

          ///video switch
          if (widget.type != "Written") {
            uploadVideo = true;
          }

          ///Recipe preparation time
          if (recipeDetailed.cookingTime!.cookingTime! > 60) {
            double doubleNumberCookingHrs =
                recipeDetailed.cookingTime!.cookingTime! / 60;
            cookingTimeHrs = doubleNumberCookingHrs.toInt();
            int doubleNumberCookingMin =
                recipeDetailed.cookingTime!.cookingTime! -
                    (60 * doubleNumberCookingHrs.toInt());
            cookingTimeMin = doubleNumberCookingMin.toInt();
          } else {
            cookingTimeMin = recipeDetailed.cookingTime!.cookingTime!;
            cookingTimeHrs = 0;
          }

          if (recipeDetailed.cookingTime!.preparationTime! > 60) {
            double doubleNumberPreparationHrs =
                recipeDetailed.cookingTime!.preparationTime! / 60;
            preparationHrs = doubleNumberPreparationHrs.toInt();
            int doubleNumberPreparationMin =
                recipeDetailed.cookingTime!.preparationTime! -
                    (60 * doubleNumberPreparationHrs.toInt());
            preparationMin = doubleNumberPreparationMin.toInt();
          } else {
            preparationMin = recipeDetailed.cookingTime!.preparationTime!;
            preparationHrs = 0;
          }

          if (recipeDetailed.cookingTime!.bakingTime! > 60) {
            double doubleNumberBakingHrs =
                recipeDetailed.cookingTime!.bakingTime! / 60;
            bakingTimeHrs = doubleNumberBakingHrs.toInt();
            int doubleNumberBakingMin =
                recipeDetailed.cookingTime!.bakingTime! -
                    (60 * doubleNumberBakingHrs.toInt());
            bakingTimeMin = doubleNumberBakingMin.toInt();
          } else {
            bakingTimeMin = recipeDetailed.cookingTime!.bakingTime!;
            bakingTimeHrs = 0;
          }

          if (recipeDetailed.cookingTime!.restingTime! > 60) {
            double doubleNumberRestingHrs =
                recipeDetailed.cookingTime!.restingTime! / 60;
            restingTimeHrs = doubleNumberRestingHrs.toInt();
            int doubleNumberRestingMin =
                recipeDetailed.cookingTime!.restingTime! -
                    (60 * doubleNumberRestingHrs.toInt());
            restingTimeMin = doubleNumberRestingMin.toInt();
          } else {
            restingTimeMin = recipeDetailed.cookingTime!.restingTime!;
            restingTimeHrs = 0;
          }

          ///video description
          if (widget.type != "Written") {
            videoDescriptionController.text =
                recipeDetailed.recipeStep![0].description == null
                    ? ""
                    : recipeDetailed.recipeStep![0].description!;
          }

          ///Recipe brand
          if (recipeDetailed.brands!.isEmpty) {
            brandController.add(RecipeBrands(
                brandDetails: TextEditingController(),
                brandName: TextEditingController()));
          } else {
            for (int i = 0; i < recipeDetailed.brands!.length; i++) {
              brandController.add(RecipeBrands(
                  brandDetails: TextEditingController(
                      text: recipeDetailed.brands![i].description.toString() ==
                              "null"
                          ? ""
                          : recipeDetailed.brands![i].description.toString()),
                  brandName: TextEditingController(
                      text: recipeDetailed.brands![i].title.toString())));
            }
          }

          ///Ingredients
          if (recipeDetailed.ingredient!.isEmpty) {
            print("IF IF IF IF IF");
            quantityController = <TextEditingController>[
              TextEditingController(),
              TextEditingController(),
              TextEditingController()
            ];

            ingredientsController = <TextEditingController>[
              TextEditingController(),
              TextEditingController(),
              TextEditingController()
            ];
            StringListConstraint.unitListType.add(UnitList());
            StringListConstraint.unitListType.add(UnitList());
            StringListConstraint.unitListType.add(UnitList());
          } else {
            for (int i = 0; i < recipeDetailed.ingredient!.length; i++) {
              final int index2 = StringListConstraint.unitList.indexWhere(
                  (element) =>
                      element.id == recipeDetailed.ingredient![i].unitId);

              ingredientsController.add(TextEditingController(
                  text: recipeDetailed.ingredient![i].ingredient));
              quantityController.add(TextEditingController(
                  text: recipeDetailed.ingredient![i].qty!.toString()));
              StringListConstraint.unitListType
                  .add(StringListConstraint.unitList[index2]);
            }
          }

          ///Video
          if (widget.type != "Written") {
            videoUrl =
                "${recipeDetailed.recipeStep!.isEmpty ? "" : "${recipeDetailed.recipeStep![0].file![0] == "/" ? recipeDetailed.recipeStep![0].file!.substring(1, recipeDetailed.recipeStep![0].file!.length) : recipeDetailed.recipeStep![0].file!}"}";
            print("AAAAAAAAAAAAAAAAAAAAAA${videoUrl}");
            resetPlayer();
          }
        }
        setState(() {});
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  /// Listen Update Recipe
  listenUpdateRecipe() {
    addRecipeBloc.addRecipeState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.success == true) {
          // var a = await eventIsNowUnderReviewBs();
          // if (a == true) {
          utensilsList.clear();
          brandForRecipeList.clear();
          ingredientQty.clear();
          ingredientUnit.clear();
          ingredientIngredient.clear();
          recipeStepList.clear();
          recipesListImage.clear();
          Provider.of<HomeTabController>(context, listen: false)
              .changeProductTab(Tabs.home, 0);
          AppUtils.instance
              .pushScreen(context, const MainHomeScreen(), isRemoveUntil: true);
          // }
          if (mounted) {
            setState(() {});
          }
        } else {
          if (value.data!.message == APIMessageStringConstants.unAuthorized) {
            StringConstraint.unAuthorisedText.showToast(context);
            Provider.of<HomeTabController>(context, listen: false)
                .changeProductTab(Tabs.home, 0);
            AppUtils.instance.popScreen(context);
            SharedPref.localStorage.remove(SharedPrefConstraint.token);
          } else {
            setState(() {
              value.data!.message!.showToast(context);
            });
          }
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  /// listen Upload Image
  listenUploadImage(String path, String place) {
    // print("X1");
    uploadImageBloc.uploadImageState.listen((value) async {
      // print("X2");
      if (value.isCompleted()) {
        print("X3");
        if (value.data!.success == true) {
          setState(() {
            if (place == "RecipeImage") {
              setState(() {});
              stepImageUploaded = true;
            } else if (place == "CoverImage") {
              coverImageUploaded = true;
            } else if (place == "Video") {
              videoUploaded = true;
            }
          });
          uploadImageData = value.data!.data!;
          if (uploadImageData.uploadURL != null) {
            Provider.of<UploadRecipeController>(context, listen: false)
                .changeUploadRecipe(true);
            UploadFile uploadFile = UploadFile();
            var uploadStatusCode =
                await uploadFile.call(uploadImageData.uploadURL, File(path));
            if (uploadStatusCode >= 200 || uploadStatusCode < 300) {
              Provider.of<UploadRecipeController>(navigatorKey.currentContext!,
                      listen: false)
                  .changeUploadRecipe(false);
              setState(() {
                stepImageUploaded = false;
                coverImageUploaded = false;
                videoUploaded = false;
                resetPlayer();
              });
              print("Hello World::::::::::::::::::::::::::");
            } else {
              Provider.of<UploadRecipeController>(navigatorKey.currentContext!,
                      listen: false)
                  .changeUploadRecipe(false);
            }
            // print("X9");
          }
          setState(() {});
        } else {}
      }
      if (value.isError()) {
        // print("X10");
      }
    });
  }

  // listenUploadImage() {
  //   print("X1");
  //   uploadImageBloc.uploadImageState.listen((value) async {
  //     print("X2");
  //     if (value.isCompleted()) {
  //       print("X3");
  //       if (value.data!.success == true) {
  //         print("X4");
  //         uploadImageData = value.data!.data!;
  //         if (uploadImageData.uploadURL != null) {
  //           Provider.of<UploadRecipeController>(context, listen: false)
  //               .changeUploadRecipe(true);
  //           print("X5");
  //           UploadFile uploadFile = UploadFile();
  //           print("X6");
  //           if (result != null) {
  //             Provider.of<UploadRecipeController>(context, listen: false)
  //                 .changeProductTab(UploadTabs.video);
  //
  //             print("IF Condition");
  //             fileImage = File(videoUrl);
  //           } else if (recipeStep[selectedIndex].image != "") {
  //             Provider.of<UploadRecipeController>(context, listen: false)
  //                 .changeProductTab(UploadTabs.stepImage);
  //
  //             print("Else If");
  //             fileImage = File(recipeStep[selectedIndex].image.toString());
  //             recipeStep[selectedIndex].image = "users/${getUserId()}/recipes/" +  recipeStep[selectedIndex].image!.split("/").last;
  //             print("sarkhe sarkhe ${ recipeStep[selectedIndex].image}");
  //           } else {
  //             Provider.of<UploadRecipeController>(context, listen: false)
  //                 .changeProductTab(UploadTabs.coverPhoto);
  //             print("Else");
  //             fileImage = File(recipeCoverImage);
  //           }
  //           print("X7");
  //           print("X8");
  //           print(uploadImageData.uploadURL);
  //           var a = await uploadFile.call(
  //               uploadImageData.uploadURL.toString(), fileImage!);
  //           if(a >=200 || a<300)
  //           {
  //             Provider.of<UploadRecipeController>(navigatorKey.currentContext!,
  //                 listen: false)
  //                 .changeUploadRecipe(false);
  //           }
  //           else{
  //             Provider.of<UploadRecipeController>(navigatorKey.currentContext!,
  //                 listen: false)
  //                 .changeUploadRecipe(false);
  //             StringConstraint.somethingWrong3.showToast(context);
  //           }
  //           print("X9");
  //         }
  //       } else {}
  //     }
  //     if (value.isError()) {
  //       print("X10");
  //     }
  //
  //   });
  // }

  @override
  void dispose() {
    super.dispose();
    controller.pause();
    controller.dispose();
    controller.removeListener(() {});
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return WillPopScope(
      onWillPop: () async {
        recipeDraft();
        return true;
      },
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackGroundColor,
        appBar: AppBar(
          backgroundColor: AppColors.scaffoldBackGroundColor,
          elevation: 0,
          leadingWidth: size.width * 0.065,
          leading: InkWell(
            onTap: () {
              Provider.of<BottomNavigationController>(context, listen: false)
                  .changeController(false);
              setState(() {
                recipeDraft();
              });
            },
            child: Padding(
              padding: EdgeInsets.only(left: size.width * 0.01),
              child: Icon(
                Platform.isAndroid
                    ? Icons.arrow_back
                    : Icons.arrow_back_ios_outlined,
                size: size.width * 0.08,
                color: AppColors.primaryColor,
              ),
            ),
          ),
          centerTitle: false,
          title: Text(
            capitalizeAllSentence(StringConstraint.updateRecipe),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: AppFont.latoRegular,
              letterSpacing: 0.5,
              fontSize: size.width * 0.055,
              color: AppColors.appBarBlackText,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        body: Form(
          key: formGlobalKey,
          child: _updateRecipeMain(size),
        ),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 1.5,
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
                vertical: size.height * 0.015, horizontal: size.width * 0.04),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      recipeDraft();
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        border: Border.all(color: AppColors.appRedColor),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10))),
                    height: size.height * 0.08,
                    width: size.width * 0.43,
                    child: Center(
                      child: Text(
                        StringConstraint.close,
                        style: TextStyle(
                            color: AppColors.appRedColor,
                            fontSize: size.width * 0.05),
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    if (allTextFieldEmpty() == true) {
                      validationAndUpdateRecipeApiCall();
                    } else {
                      validationMessages();
                    }

                    // if(formGlobalKey.currentState!.validate()) {
                    //   formGlobalKey.currentState!.save();
                    // }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        color: allTextFieldEmpty() == true
                            ? AppColors.primaryColor
                            : AppColors.lightGrey,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10))),
                    height: size.height * 0.08,
                    width: size.width * 0.43,
                    child: Center(
                      child: Text(
                        StringConstraint.submitC,
                        style: TextStyle(
                            color: allTextFieldEmpty() == true
                                ? Colors.white
                                : Colors.black,
                            fontSize: size.width * 0.05),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _updateRecipeMain(Size size) => StreamBuilder<RecipeDetailedState>(
      stream: recipeDetailedBloc.detailedState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return CustomLoader(size: size.width * 0.2);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return updateRecipeMain(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return updateRecipeMain(size);
        }
        return updateRecipeMain(size);
      });

  // Widget _uploadImage({required int index}) =>
  //     StreamBuilder<UploadImageState>(
  //         stream: uploadImageBloc.uploadImageState,
  //         builder: (context, snapshot) {
  //           if (snapshot.data?.isLoading() ?? false) {
  //             return uploadImage(
  //               index: index,
  //               index2: indexCircular,
  //             );
  //           }
  //
  //           if (snapshot.data?.isCompleted() ?? false) {
  //             return uploadImage(
  //               index: index,
  //             );
  //           }
  //
  //           if (snapshot.data?.isError() ?? false) {
  //             return uploadImage(
  //               index: index,
  //             );
  //           }
  //
  //           return uploadImage(
  //             index: index,
  //           );
  //         });
  //
  // Widget uploadImage({required int index, int? index2}) {
  //   size = MediaQuery
  //       .of(context)
  //       .size;
  //   return
  // }

  Widget updateRecipeMain(Size size) {
    ///Close Icon
    Icon closeIcon =
        Icon(Icons.close, color: Colors.black, size: size.width * 0.05);

    return Container(
      decoration: ComponentConstraint.whiteDecoration,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
        child: SingleChildScrollView(
          // reverse: true,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
                child: SizedBox(
                  height: size.height * 0.08,
                  child: LayoutBuilder(builder: (context, constraint) {
                    return SizedBox(
                      height: constraint.maxHeight,
                      child: Row(
                        children: [
                          ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: SizedBox(
                                  // width: constraint.maxWidth * 0.18,
                                  height: constraint.maxHeight,
                                  child: ShowImageProfile(getUserImage()))),
                          SizedBox(
                            width: constraint.maxWidth * 0.03,
                          ),
                          Flexible(
                            child: ProfileConstraint().profileNameWidget(
                                size: size,
                                text: getUserName() == "null"
                                    ? ""
                                    : getUserName()),
                          )
                        ],
                      ),
                    );
                  }),
                ),
              ),

              /// Recipe Name
              Padding(
                padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: TextFormField(
                    textCapitalization: TextCapitalization.sentences,
                    cursorColor: Colors.black,
                    style: ProfileConstraint.searchTextStyle(size),
                    controller: recipeNameController,
                    maxLength: 50,
                    inputFormatters: [
                      NoLeadingSpaceFormatter(),
                      FilteringTextInputFormatter.deny(REGEX_EMOJI),
                    ],
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Recipe Name",
                      hintStyle: ComponentConstraint.defaultHintTextStyle(),
                      filled: true,
                      suffixIcon: ComponentConstraint.editIcon(size),
                    ),
                  ),
                ),
              ),

              /// Show Loading Indicator When Upload Cover Image

              Container(
                width: size.width,
                // height: size.height * 0.3,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey)),
                child: recipeCoverImage == ""
                    ? InkWell(
                        onTap: () {
                          chooseFromGalleryOrCamera("cover");
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.07),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.camera_alt_outlined,
                                  color: Colors.black),
                              Text(
                                StringConstraint.addCoverPhoto,
                                style: TextStyle(
                                    fontFamily: AppFont.latoRegular,
                                    fontSize: size.width * 0.05),
                              ),
                            ],
                          ),
                        ),
                      )
                    : coverImageUploaded == true
                        ? Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: size.width * 0.02,
                                vertical: size.width * 0.02),
                            child: CustomLoader(size: size.width * 0.08),
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                                "${StringConstraint.s3ImageURL}/$recipeCoverImage",
                                errorBuilder: (context, url, error) => new Icon(
                                      Icons.error_outline_outlined,
                                      color: AppColors.primaryColor,
                                    ),
                                fit: BoxFit.cover)),
              ),

              recipeCoverImage == ""
                  ? Container()
                  : InkWell(
                      onTap: () {
                        if (Provider.of<UploadRecipeController>(context,
                                    listen: false)
                                .uploadRecipe ==
                            true) {
                          StringConstraint.waitSometime.showToast(context);
                        } else {
                          setState(() {
                            recipeCoverImage = "";
                          });
                        }
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(
                            Icons.delete,
                            color: Colors.grey,
                            size: size.width * 0.07,
                          ),
                        ],
                      ),
                    ),

              /// Recipe Card
              Padding(
                padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
                child: Text(StringConstraint.recipeCard,
                    style: ComponentConstraint.headingTextStyle(size)),
              ),

              /// Recipe Description
              Padding(
                padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
                child: Text(StringConstraint.recipeDescription,
                    style: ComponentConstraint.headerTextStyle(size)),
              ),

              /// Recipe Description
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: TextFormField(
                  textCapitalization: TextCapitalization.sentences,
                  cursorColor: Colors.black,
                  style: ProfileConstraint.searchTextStyle(size),
                  keyboardType: TextInputType.multiline,
                  controller: recipeDescriptionController,
                  inputFormatters: [
                    NoLeadingSpaceFormatter(),
                    FilteringTextInputFormatter.deny(REGEX_EMOJI),
                  ],
                  maxLines: 3,
                  maxLength: 500,
                  decoration: InputDecoration(
                      filled: true,
                      suffixIcon: ComponentConstraint.editIcon(size),
                      focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent))),
                ),
              ),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: size.width * 0.02),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ///Selection of Diet Category
                          InkWell(
                            onTap: () {
                              showCategory(
                                  headerText: StringConstraint.dietCategory,
                                  list: StringListConstraint.dietCategory);
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ///Diet Category Text
                                Text(StringConstraint.dietCategory,
                                    style: ComponentConstraint.headerTextStyle(
                                        size)),

                                ///Edit Icon
                                ComponentConstraint.editIcon(size),
                              ],
                            ),
                          ),

                          ///Show Selected Diet Category
                          Text(selectedDietCategory,
                              style:
                                  ComponentConstraint.subHeaderTextStyle(size)),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ///Selection of Portion Quantity
                        InkWell(
                          onTap: () {
                            showPortionQuantitySheet();
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ///Portion Quantity
                              Text(StringConstraint.portionQuantity,
                                  style: ComponentConstraint.headerTextStyle(
                                      size)),

                              ///Edit Icon
                              ComponentConstraint.editIcon(size),
                            ],
                          ),
                        ),
                        // Visibility(
                        //     visible: selectedPortionQuantity == "" && check == true
                        //         ? true
                        //         : false,
                        //     child: Text(StringConstraint.selectPortionId,style: TextStyle(color: Colors.red.shade700,fontSize: size.width * 0.035),)),
                        Text(selectedPortionQuantity,
                            style:
                                ComponentConstraint.subHeaderTextStyle(size)),
                      ],
                    ),
                  )
                ],
              ),

              /// Recipe Preparation Time
              Padding(
                padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                child: Text(StringConstraint.recipePreparationTime,
                    style: ComponentConstraint.headerTextStyle(size)),
              ),

              /// Preparation Time(Preparation , Cooking , Baking , Resting)
              Padding(
                padding: EdgeInsets.only(bottom: size.height * 0.01),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ///Preparation
                    Column(
                      children: [
                        ///Selection Of Preparation Time
                        InkWell(
                          onTap: () {
                            cookingCalculatorBottomSheet(
                              headerText: StringConstraint.preparation,
                            );
                          },
                          child: Container(
                            height: size.height * 0.12,
                            width: size.width * 0.2,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black12,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(preparationTime.toString(),
                                    style: ComponentConstraint.cookingTextStyle(
                                        size)),
                                Text(
                                  preparationTime == 0 || preparationTime == 1
                                      ? StringConstraint.min
                                      : StringConstraint.mins,
                                  style: ComponentConstraint.minTextStyle(size),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Text(
                          StringConstraint.preparation,
                          style:
                              ComponentConstraint.subHeaderBlackTextStyle(size),
                        ),
                      ],
                    ),

                    /// Cooking
                    Column(
                      children: [
                        ///Selection Of Cooking Time
                        InkWell(
                          onTap: () {
                            cookingCalculatorBottomSheet(
                              headerText: StringConstraint.cooking,
                            );
                          },
                          child: Container(
                            height: size.height * 0.12,
                            width: size.width * 0.2,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black12,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(cookingTime.toString(),
                                    style: ComponentConstraint.cookingTextStyle(
                                        size)),
                                Text(
                                  cookingTime == 0 || cookingTime == 1
                                      ? StringConstraint.min
                                      : StringConstraint.mins,
                                  style: ComponentConstraint.minTextStyle(size),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Text(
                          StringConstraint.cooking,
                          style:
                              ComponentConstraint.subHeaderBlackTextStyle(size),
                        ),
                      ],
                    ),

                    /// Baking
                    Column(
                      children: [
                        ///Selection Of Baking Time
                        InkWell(
                          onTap: () {
                            cookingCalculatorBottomSheet(
                              headerText: StringConstraint.baking,
                            );
                          },
                          child: Container(
                            height: size.height * 0.12,
                            width: size.width * 0.2,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black12,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(bakingTime.toString(),
                                    style: ComponentConstraint.cookingTextStyle(
                                        size)),
                                Text(
                                  bakingTime == 0 || bakingTime == 1
                                      ? StringConstraint.min
                                      : StringConstraint.mins,
                                  style: ComponentConstraint.minTextStyle(size),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Text(
                          StringConstraint.baking,
                          style:
                              ComponentConstraint.subHeaderBlackTextStyle(size),
                        ),
                      ],
                    ),

                    /// Resting
                    Column(
                      children: [
                        ///Selection Of Resting Time
                        InkWell(
                          onTap: () {
                            cookingCalculatorBottomSheet(
                              headerText: StringConstraint.resting,
                            );
                          },
                          child: Container(
                            height: size.height * 0.12,
                            width: size.width * 0.2,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black12,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(restingTime.toString(),
                                    style: ComponentConstraint.cookingTextStyle(
                                        size)),
                                Text(
                                  restingTime == 0 || restingTime == 1
                                      ? StringConstraint.min
                                      : StringConstraint.mins,
                                  style: ComponentConstraint.minTextStyle(size),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Text(
                          StringConstraint.resting,
                          style:
                              ComponentConstraint.subHeaderBlackTextStyle(size),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              /// Ingredients
              InkWell(
                onTap: () {
                  showIngredientsSheet();
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            StringConstraint.ingredients,
                            style: ComponentConstraint.headerTextStyle(size),
                          ),

                          ///Edit Icon
                          ComponentConstraint.editIcon(size),
                        ],
                      ),
                      ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: ingredientsList.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: size.height * 0.005),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Flexible(
                                    child: Text(
                                        ingredientsList[index]
                                            .ingredients
                                            .toString(),
                                        style: ComponentConstraint
                                            .subHeaderTextStyle(size)),
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                          "${ingredientsList[index].quantity.toString()} ${double.parse(ingredientsList[index].quantity.toString()) <= 1.00 ? ingredientsList[index].unitList!.name![ingredientsList[index].unitList!.name!.length - 1] == "s" ? ingredientsList[index].unitList!.name!.substring(0, ingredientsList[index].unitList!.name!.length - 1) : ingredientsList[index].unitList!.name : ingredientsList[index].unitList!.name}",
                                          style: ComponentConstraint
                                              .subHeaderTextStyle(size)),
                                      ingredientsList.length > 3
                                          ? InkWell(
                                              onTap: () {
                                                setState(() {
                                                  ingredientsList
                                                      .removeAt(index);
                                                  quantityController
                                                      .removeAt(index);
                                                  StringListConstraint.unitList
                                                      .removeAt(index);
                                                  ingredientsController
                                                      .removeAt(index);
                                                });
                                              },
                                              child: Icon(
                                                Icons.remove_circle,
                                                color: AppColors.appRedColor,
                                              ))
                                          : Container()
                                    ],
                                  )
                                ],
                              ),
                            );
                          })
                    ],
                  ),
                ),
              ),

              ///Utensils
              InkWell(
                onTap: () {
                  showBottomSheet(
                      headerText: "Add ${StringConstraint.utensils}",
                      subText: StringConstraint.utensils);
                },
                child: Padding(
                  padding: EdgeInsets.only(bottom: size.height * 0.02),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(StringConstraint.utensils,
                              style: ComponentConstraint.headerTextStyle(size)),
                          ComponentConstraint.editIcon(size),
                        ],
                      ),
                      SizedBox(
                        width: size.width,
                        child: Wrap(
                            crossAxisAlignment: WrapCrossAlignment.start,
                            children: utensilsController
                                .map(
                                  (interest) => interest.text.isEmpty
                                      ? Container()
                                      : Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: size.width * 0.02,
                                              vertical: size.height * 0.005),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade200,
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              boxShadow: [
                                                const BoxShadow(
                                                  color: Colors.black54,
                                                  blurRadius: 1.5,
                                                ),
                                              ],
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: size.width * 0.02,
                                                  vertical:
                                                      size.height * 0.005),
                                              child: InkWell(
                                                onTap: () {
                                                  setState(() {
                                                    utensilsController
                                                        .remove(interest);
                                                  });
                                                },
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.end,
                                                  children: [
                                                    Text(
                                                      interest.text,
                                                      style: TextStyle(
                                                          fontSize: size.width *
                                                              0.045,
                                                          fontFamily: AppFont
                                                              .latoRegular),
                                                    ),

                                                    ///Close Icon
                                                    closeIcon
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                )
                                .toList()),
                      ),
                    ],
                  ),
                ),
              ),

              ///Dish Type
              InkWell(
                onTap: () {
                  showDishType(
                      headerText: StringConstraint.dishType,
                      list: StringListConstraint.dishType);
                },
                child: Padding(
                  padding: EdgeInsets.only(bottom: size.height * 0.02),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(StringConstraint.dishType,
                              style: ComponentConstraint.headerTextStyle(size)),
                          ComponentConstraint.editIcon(size),
                        ],
                      ),

                      // Visibility(
                      //     visible: dishType == "" ? true : false,
                      //     child: Text(StringConstraint.dishTypeValidator,style: TextStyle(color: Colors.red.shade700),)),

                      Visibility(
                        visible: dishType == "" ? false : true,
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: size.width * 0.01, top: size.height * 0.01),
                          child: dishTypee == ""
                              ? Container()
                              : Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(15),
                                    boxShadow: [
                                      const BoxShadow(
                                        color: Colors.black54,
                                        blurRadius: 1.5,
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: size.width * 0.02,
                                        vertical: size.height * 0.005),
                                    child: InkWell(
                                      onTap: () {
                                        setState(() {
                                          dishTypee = "";
                                        });
                                      },
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            dishTypee,
                                            style: TextStyle(
                                                fontSize: size.width * 0.045,
                                                fontFamily:
                                                    AppFont.latoRegular),
                                          ),
                                          closeIcon
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              ///Cuisine Type
              InkWell(
                onTap: () {
                  showCuisineType(
                      headerText: StringConstraint.cuisineType,
                      list: StringListConstraint.cuisinesType);
                },
                child: Padding(
                  padding: EdgeInsets.only(bottom: size.height * 0.02),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(StringConstraint.cuisineType,
                              style: ComponentConstraint.headerTextStyle(size)),
                          ComponentConstraint.editIcon(size),
                        ],
                      ),

                      // Visibility(
                      //     visible: cuisineType == "" ? true : false,
                      //     child: Text(StringConstraint.cuisineTypeValidator,style: TextStyle(color: Colors.red.shade700),)),

                      Visibility(
                        visible: cuisineType == "" ? false : true,
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: size.width * 0.01, top: size.height * 0.01),
                          child: cuisineTypee == ""
                              ? Container()
                              : Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(15),
                                    boxShadow: [
                                      const BoxShadow(
                                        color: Colors.black54,
                                        blurRadius: 1.5,
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: size.width * 0.02,
                                        vertical: size.height * 0.005),
                                    child: InkWell(
                                      onTap: () {
                                        setState(() {
                                          cuisineTypee = "";
                                        });
                                      },
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            cuisineTypee,
                                            style: TextStyle(
                                                fontSize: size.width * 0.045,
                                                fontFamily:
                                                    AppFont.latoRegular),
                                          ),
                                          closeIcon
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              ///Brands for Recipe
              InkWell(
                onTap: () {
                  showBrandsSheet();
                  // showBottomSheet(
                  //     headerText: StringConstraint.addIngredientsBrand,
                  //     subText: StringConstraint.ingredients);
                },
                child: Padding(
                  padding: EdgeInsets.only(bottom: size.height * 0.02),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(StringConstraint.brandsForRecipe,
                              style: ComponentConstraint.headerTextStyle(size)),
                          ComponentConstraint.editIcon(size),
                        ],
                      ),

                      ///Brand Details Display
                      brandController.isEmpty ||
                              brandController[0].brandName!.text == ""
                          ? Container()
                          : BrandController(
                              brandController: brandController,
                            ),
                    ],
                  ),
                ),
              ),

              /// Switch Image Or Video
              Row(
                children: [
                  Flexible(
                    child: Text(
                      StringConstraint.imageOrVideo,
                      style: TextStyle(
                          fontSize: size.width * 0.042,
                          color: Colors.black54,
                          fontFamily: AppFont.latoRegular),
                    ),
                  ),
                  FlutterSwitch(
                    activeColor: Colors.green.withOpacity(0.5),
                    activeToggleColor: Colors.green,
                    inactiveColor: AppColors.appRedColor.withOpacity(0.5),
                    inactiveToggleColor: AppColors.appRedColor,
                    width: size.width * 0.17,
                    height: size.height * 0.05,
                    valueFontSize: 25.0,
                    toggleSize: size.width * 0.08,
                    value: uploadVideo,
                    showOnOff: false,
                    onToggle: (val2) {
                      setState(() {
                        uploadVideo = val2;
                      });
                    },
                  ),
                ],
              ),

              /// Video Visibility
              Visibility(
                visible: uploadVideo == true ? true : false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Add a Video
                    videoUrl == ""
                        ? InkWell(
                            onTap: () async {
                              // XFile? recipeVideo = await ImagePicker().pickVideo(source: ImageSource.gallery);
                              // controller = BetterVideoPlayerController();
                              var appDir = (await getTemporaryDirectory()).path;
                              new Directory(appDir).delete(recursive: true);

                              result = await FilePicker.platform
                                  .pickFiles(type: FileType.video);

                              String dir =
                                  path.dirname(result!.files.single.path!);
                              String newPath = path.join(dir,
                                  "${DateTime.now().microsecondsSinceEpoch}.mp4");
                              print("SDSDSDSDSDSDSDSDSDSSSSDSDDS$newPath");
                              File file = File(result!.files.single.path!);
                              file.renameSync(newPath);
                              // print("DSDSDSDSDSDS${file.path}");

                              List<String> strarray = file.path.split("/");
                              print("aaaaaaaaaaaaaa$strarray");

                              strarray.removeAt(strarray.length - 1);
                              strarray.add(newPath.split('/').last);
                              var a = strarray.join("/");

                              print("2222222222222222$a");

                              if (result != null) {
                                print("Result ==>>> $result");
                                print(
                                    "NNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN==================${"users/${getUserId()}/recipes/videos${result!.files.single.path}"}");

                                videoUrl =
                                    "users/${getUserId()}/recipes/videos/${a.split('/').last}";
                                // print("Video name is ${videoUrl}");
                                uploadImageBloc.uploadImageDs(
                                    key:
                                        "users/${getUserId()}/recipes/videos/${a.split('/').last}",
                                    contentType: "video/mp4");
                                listenUploadImage(a, "Video");
                              } else {}
                              setState(() {});
                            },
                            child: Padding(
                              padding: EdgeInsets.only(
                                  top: size.height * 0.02,
                                  bottom: size.height * 0.01),
                              child: Container(
                                width: size.width,
                                height: size.height * 0.2,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: Colors.grey)),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.camera_alt_outlined,
                                        color: Colors.black),
                                    Text(StringConstraint.addFullVideo,
                                        style:
                                            ComponentConstraint.headerTextStyle(
                                                size))
                                  ],
                                ),
                              ),
                            ),
                          )
                        : Padding(
                            padding: EdgeInsets.only(
                                top: size.height * 0.02,
                                bottom: size.height * 0.01),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: SizedBox(
                                height: size.height * 0.45,
                                width: size.width,
                                child: AspectRatio(
                                  aspectRatio: 16.0 / 9.0,
                                  child: videoUploaded == true
                                      ? Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: size.width * 0.02,
                                              vertical: size.width * 0.02),
                                          child: CustomLoader(
                                              size: size.width * 0.08),
                                        )
                                      : BetterVideoPLayerNetwork(
                                          url:
                                              // "${StringConstraint.s3ImageURL}/$videoUrl"
                                          "${StringConstraint.s3PrefixVideoURL}$videoUrl/index.m3u8"
                                          ),
                                ),
                              ),
                            ),
                          ),
                    // Text(
                    //   result == null
                    //       ? ""
                    //       : result!.files.single.path.toString(),
                    // ),
                    videoUrl == ''
                        ? Container()
                        : InkWell(
                            onTap: () {
                              setState(() {
                                print("VideoUrl ===>>>>>>>>>>>>>>>>>$videoUrl");
                                videoUrl = '';
                                // controller.pause();
                                // controller.detachVideoPlayerController();
                                // // controller.dispose();
                                // controller.removeListener(() {});

                                // controller = BetterVideoPlayerController();
                              });
                              setState(() {});
                            },
                            child: videoUploaded == true
                                ? Container()
                                : Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Icon(
                                        Icons.delete,
                                        color: Colors.grey,
                                        size: size.width * 0.07,
                                      ),
                                    ],
                                  ),
                          ),

                    ///Video Description
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: size.height * 0.01),
                      child: Text(StringConstraint.addFullVideoDescription,
                          style: ComponentConstraint.headerTextStyle(size)),
                    ),

                    /// Video Description
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: TextField(
                        cursorColor: Colors.black,
                        style:
                            TextStyle(fontFamily: AppFont.textFieldFontStyle),
                        keyboardType: TextInputType.streetAddress,
                        controller: videoDescriptionController,
                        maxLines: 3,
                        inputFormatters: [
                          NoLeadingSpaceFormatter(),
                          FilteringTextInputFormatter.deny(REGEX_EMOJI),
                        ],
                        decoration: InputDecoration(
                            filled: true,
                            suffixIcon: ComponentConstraint.editIcon(size),
                            focusedBorder: const OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Colors.transparent))),
                      ),
                    ),
                  ],
                ),
              ),

              /// Image Visibility
              Visibility(
                visible: uploadVideo == false ? true : false,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: size.height * 0.02),
                      child: Center(
                          child: Text(
                        StringConstraint.ifImage,
                        style: ComponentConstraint.headerTextStyle(size),
                      )),
                    ),

                    /// Show Loading Indicator When Step Image
                    Visibility(
                      visible: Provider.of<UploadRecipeController>(context,
                                      listen: true)
                                  .currentProductTab ==
                              UploadTabs.stepImage &&
                          Provider.of<UploadRecipeController>(context,
                                      listen: true)
                                  .uploadRecipe ==
                              true,
                      child: Padding(
                        padding: EdgeInsets.only(top: size.height * 0.01),
                        child: Row(
                          children: [
                            CustomLoader(size: size.width * 0.02),
                            // CircularProgressIndicator(color: AppColors.primaryColor),
                            Expanded(
                              flex: 4,
                              child: Text(
                                StringConstraint.uploadInProgress,
                                style:
                                    ProfileConstraint.textFieldTextStyle(size),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: size.height * 0.01),
                      child: ReorderableListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: recipeStep.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Column(
                            key: ValueKey(recipeStep[index]),
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: size.height * 0.01),
                                child: InkWell(
                                  onTap: () {
                                    setState(() {
                                      selectedIndex = index;
                                    });
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                        right: size.width * 0.005),
                                    child: SizedBox(
                                      height: size.height * 0.1,
                                      child: Row(
                                        key: ValueKey(recipeStep[index]),
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text("${index + 1}",
                                                  style: TextStyle(
                                                      fontSize:
                                                          size.width * 0.055,
                                                      fontFamily:
                                                          AppFont.latoSemiBold,
                                                      fontWeight:
                                                          FontWeight.w600)),
                                            ],
                                          ),
                                          Expanded(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.grey.shade200,
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              // height: size.height * 0.12,
                                              //  width: containerWidth,
                                              child: Padding(
                                                padding: EdgeInsets.only(
                                                    top: size.height * 0.01,
                                                    right: size.width * 0.02,
                                                    bottom:
                                                        size.height * 0.005),
                                                child: RawScrollbar(
                                                  scrollbarOrientation:
                                                      ScrollbarOrientation
                                                          .right,
                                                  thumbColor:
                                                      AppColors.textFontColor2,
                                                  controller: recipeStep[index]
                                                      .scrollController,
                                                  radius:
                                                      const Radius.circular(10),
                                                  isAlwaysShown: true,
                                                  thickness: 3,
                                                  child: TextFormField(
                                                    textCapitalization:
                                                        TextCapitalization
                                                            .sentences,

                                                    style: ProfileConstraint
                                                        .searchTextStyle(size),
                                                    maxLines: 2,
                                                    maxLength: 500,
                                                    scrollController:
                                                        recipeStep[index]
                                                            .scrollController,
                                                    inputFormatters: [
                                                      NoLeadingSpaceFormatter(),
                                                      FilteringTextInputFormatter.deny(REGEX_EMOJI),
                                                    ],
                                                    autovalidateMode:
                                                        AutovalidateMode
                                                            .onUserInteraction,
                                                    // scrollPhysics: PageScrollPhysics(),
                                                    controller:
                                                        recipeStep[index]
                                                            .details,
                                                    cursorColor: Colors.black,
                                                    decoration: InputDecoration(
                                                      contentPadding:
                                                          EdgeInsets.fromLTRB(
                                                              size.width * 0.02,
                                                              size.width * 0.01,
                                                              size.width * 0.01,
                                                              size.width *
                                                                  0.005),
                                                      border: InputBorder.none,
                                                      hintText:
                                                          'Enter the recipe step here...',
                                                      hintStyle: ProfileConstraint
                                                          .searchHintTextStyle(
                                                              size),
                                                      errorBorder:
                                                          const OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .all(Radius
                                                                          .circular(
                                                                              4)),
                                                              borderSide:
                                                                  BorderSide(
                                                                width: 1,
                                                                color:
                                                                    Colors.red,
                                                              )),
                                                      focusedBorder: const OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.all(
                                                                  Radius
                                                                      .circular(
                                                                          0.0)),
                                                          borderSide: BorderSide(
                                                              color: Colors
                                                                  .transparent)),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: size.width * 0.02,
                                          ),
                                          recipeStep[index].image == ""
                                              ? InkWell(
                                                  onTap: () async {
                                                    if (Provider.of<UploadRecipeController>(
                                                                context,
                                                                listen: false)
                                                            .uploadRecipe ==
                                                        true) {
                                                      StringConstraint
                                                          .waitSomeTime2
                                                          .showToast(context);
                                                    } else {
                                                      selectedIndex = index;
                                                      chooseFromGalleryOrCamera(
                                                          'list');
                                                    }
                                                  },
                                                  child: Container(
                                                    width: size.width * 0.2,
                                                    height: size.height * 0.1,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          Colors.grey.shade200,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                    ),
                                                    child: Padding(
                                                      padding: EdgeInsets.all(
                                                          size.width * 0.04),
                                                      child: Image.asset(
                                                          ImageConstraint
                                                              .camera,
                                                          width: 10,
                                                          height: 10),
                                                    ),
                                                  ),
                                                )
                                              : Stack(
                                                  children: [
                                                    Column(
                                                      children: [
                                                        Container(
                                                          width:
                                                              size.width * 0.2,
                                                          height:
                                                              size.height * 0.1,
                                                          decoration:
                                                              BoxDecoration(
                                                            border: Border.all(
                                                                color: Colors
                                                                    .grey),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                          ),
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                            child: stepImageUploaded ==
                                                                    true
                                                                ? Padding(
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            size.width *
                                                                                0.02,
                                                                        vertical:
                                                                            size.width *
                                                                                0.02),
                                                                    child: CustomLoader(
                                                                        size: size.width *
                                                                            0.08),
                                                                  )
                                                                :

                                                                //   Image.network(
                                                                // "${StringConstraint.s3ImageURL}/${ "users/${getUserId()}/recipes/" +
                                                                //     recipeStep[index].image!.toString()}",
                                                                //     //  "${StringConstraint.s3ImageURL}/${recipeStep[index].image.toString()}",
                                                                //       errorBuilder: (context, url, error) => new Icon(
                                                                //         Icons.error_outline_outlined,
                                                                //         color: AppColors.primaryColor,
                                                                //       ),
                                                                //       fit: BoxFit.cover)

                                                                Image.network(
                                                                    "${StringConstraint.s3ImageURL}/${recipeStep[index].image.toString()}",
                                                                    fit: BoxFit
                                                                        .cover),

                                                            // Image.file(
                                                            //     File(recipeStep[
                                                            //     index]
                                                            //         .image
                                                            //         .toString()),
                                                            //     fit: BoxFit
                                                            //         .cover),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    recipeStep[index].image ==
                                                            ""
                                                        ? Container()
                                                        : InkWell(
                                                            onTap: () {
                                                              if (Provider.of<UploadRecipeController>(
                                                                          context,
                                                                          listen:
                                                                              false)
                                                                      .uploadRecipe ==
                                                                  true) {
                                                                StringConstraint
                                                                    .waitSometime
                                                                    .showToast(
                                                                        context);
                                                              } else {
                                                                setState(() {
                                                                  recipeStep[
                                                                          index]
                                                                      .image = "";
                                                                });
                                                              }
                                                            },
                                                            child: SizedBox(
                                                              width:
                                                                  size.width *
                                                                      0.2,
                                                              height:
                                                                  size.height *
                                                                      0.1,
                                                              child: Column(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .end,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .end,
                                                                children: [
                                                                  Icon(
                                                                    Icons
                                                                        .delete,
                                                                    color: Colors
                                                                        .grey,
                                                                    size: size
                                                                            .width *
                                                                        0.06,
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                  ],
                                                ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                        onReorder: (oldIndex, newIndex) => setState(() {
                          final index =
                              newIndex > oldIndex ? newIndex - 1 : newIndex;

                          final RecipeStep = recipeStep.removeAt(oldIndex);
                          recipeStep.insert(index, RecipeStep);
                        }),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: size.height * 0.02),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Center(
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  recipeStep.add(RecipeSteps(
                                      image: "",
                                      details: TextEditingController(),
                                      scrollController: ScrollController()));
                                  selectedIndex = recipeStep.length - 1;
                                });
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color: AppColors.textFontColor2),
                                child: Padding(
                                  padding: EdgeInsets.all(size.width * 0.01),
                                  child: Icon(Icons.add,
                                      color: AppColors.textFontColor1,
                                      size: size.width * 0.05),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.05,
                          ),
                          recipeStep.length == 1
                              ? const SizedBox.shrink()
                              : Center(
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        print(recipeStep.length);
                                        recipeStep.removeLast();
                                        selectedIndex = recipeStep.length - 1;
                                        print(selectedIndex);
                                      });
                                      // "${recipeStep.length} Step Added Successfully!!".showToast(context);
                                    },
                                    child: Container(
                                      //  height: size.height * 0.03,
                                      // width: size.width * 0.1,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          color: AppColors.textFontColor2),
                                      child: Padding(
                                        padding:
                                            EdgeInsets.all(size.width * 0.01),
                                        child: Icon(Icons.remove,
                                            color: AppColors.textFontColor1,
                                            size: size.width * 0.05),
                                      ),
                                    ),
                                  ),
                                ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              /// Final note
              Padding(
                padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
                child: Text(
                  StringConstraint.finalNote,
                  style: TextStyle(
                      fontFamily: AppFont.latoRegular,
                      fontSize: size.width * 0.045),
                ),
              ),

              /// Final Note
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: TextFormField(
                  textCapitalization: TextCapitalization.sentences,

                  cursorColor: Colors.black,

                  style: ProfileConstraint.searchTextStyle(size),
                  keyboardType: TextInputType.streetAddress,

                  // validator: (value) {
                  //   if (value != null &&
                  //       finalNoteController
                  //           .text.isEmpty) {
                  //     return value.toString();
                  //   }
                  //   return null;
                  // },
                  inputFormatters: [
                    NoLeadingSpaceFormatter(),
                    FilteringTextInputFormatter.deny(REGEX_EMOJI),
                  ],
                  controller: finalNoteController,
                  maxLines: 2,
                  maxLength: 255,

                  decoration: InputDecoration(
                      filled: true,
                      suffixIcon: ComponentConstraint.editIcon(size),
                      focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent))),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ///All field empty or not validation
  allTextFieldEmpty() {
    ///Recipe Name
    if (recipeNameController.text.isEmpty) {
      return false;
    }

    ///Cover Image
    else if (recipeCoverImage == "") {
      return false;
    }

    ///Recipe Description
    else if (recipeDescriptionController.text.isEmpty) {
      return false;
    }

    ///Diet Category
    else if (selectedDietCategory == "") {
      return false;
    }

    ///Portion category
    else if (portionId == "") {
      return false;
    }

    // /// Preparation Time
    // else if (preparationTime == 0) {
    //   return false;
    // }

    ///Cooking Time or Baking Time
    else if (cookingTime == 0 && bakingTime == 0) {
      return false;
    }

    ///Portion Quantity Controller
    else if (portionQuantityController.text.isEmpty) {
      return false;
    }

    // ///Resting Time
    // else if (restingTime == 0) {
    //   return false;
    // }

    /// Ingredients
    else if (addDataIntoIngredients(value: false) == true) {
      return false;
    }

    // /// Utensils & Brands For Recipe
    // else if (utensilsAndBrands(value: false) == true) {
    //   return false;
    // }

    ///DishType ID
    else if (dishType == "") {
      return false;
    }

    ///CuisineType
    else if (cuisineType == "") {
      return false;
    }

    ///If User Upload Video
    else if (uploadVideo == true) {
      if (videoDescriptionController.text.isEmpty) {
        return false;
      }
      // if (result == null) {
      //   return false;
      // }
    }

    ///If User Upload Video
    else if (uploadVideo == false) {
      if (addRecipeStep(value: true) == true) {
        // StringConstraint.addRecipeStep.showToast(context);
        return false;
      }
    }

    return true;
  }

  validationMessages() {
    ///Recipe Name
    if (recipeNameController.text.isEmpty) {
      StringConstraint.recipeNameValidator.showToast(context);
    }

    ///Cover Image
    else if (recipeCoverImage == "") {
      StringConstraint.addCoverPhoto.showToast(context);
    }

    ///Recipe Description
    else if (recipeDescriptionController.text.isEmpty) {
      StringConstraint.recipeDesc.showToast(context);
    }

    ///Diet Category
    else if (selectedDietCategory == "") {
      StringConstraint.dietCategoryValidator.showToast(context);
    }

    ///Portion category
    else if (portionId == "") {
      StringConstraint.portionQtyValidator.showToast(context);
    }

    ///Portion Quantity Controller
    else if (portionQuantityController.text.isEmpty) {
      StringConstraint.portionQtyValidator.showToast(context);
    }

    // ///Preparation time
    // else if (preparationTime == 0) {
    //   StringConstraint.preparationTimeValidator.showToast(context);
    //   return false;
    // }

    ///Cooking time or Baking Time
    else if (cookingTime == 0 && bakingTime == 0) {
      StringConstraint.cookingTimeValidator.showToast(context);
      return false;
    }

    // ///Resting Time
    // else if (restingTime == 0) {
    //   StringConstraint.restingTimeValidator.showToast(context);
    //   return false;
    // }

    /// Ingredients
    else if (addDataIntoIngredients(value: true) == true) {
      StringConstraint.addaIngredientsValue.showToast(context);
      return false;
    }

    ///DishType ID
    else if (dishType == "") {
      StringConstraint.dishTypeValidator.showToast(context);
      return false;
    }

    ///CuisineType
    else if (cuisineType == "") {
      StringConstraint.cuisineTypeValidator.showToast(context);
      return false;
    }

    // /// Utensils & Brands For Recipe
    // else if (utensilsAndBrands(value: true) == true) {
    //   return false;
    // }

    ///If User Upload Video
    else if (uploadVideo == true) {
      if (videoUrl == "") {
        StringConstraint.selectVideo.showToast(context);

        return false;
      }
      if (videoDescriptionController.text.isEmpty) {
        StringConstraint.selectVideoDescription.showToast(context);
        return false;
      }
    }

    ///If User Upload Video
    else if (uploadVideo == false) {
      if (addRecipeStep(value: false) == true) {
        // StringConstraint.addRecipeStep.showToast(context);
        return false;
      }
    }
  }

  /// Update Recipe API Call
  validationAndUpdateRecipeApiCall() async {
    utensilsList.clear();
    brandForRecipeList.clear();
    for (int i = 0; i < utensilsController.length; i++) {
      if (utensilsController[i].text.isNotEmpty) {
        utensilsList.add(utensilsController[i].text);
      }
    }
    // for (int i = 0; i < brandsForRecipeController.length; i++) {
    //   if (brandsForRecipeController[i].text.isNotEmpty) {
    //     brandForRecipeList.add(brandsForRecipeController[i].text);
    //   }
    // }

    String lanCode = getLanguageName(recipeNameController.text);


    FormData formData = FormData.fromMap({
      "id": widget.recipeId,
      "name": recipeNameController.text.toString(),
      "diet_category": selectedDietCategoryId,
      "portion_qty": portionQuantityController.text,
      "portion_type": portionId,
      "cuisine_type": cuisineTypeId,
      "dish_type": dishTypeId,
      "language": lanCode,
      "notes": finalNoteController.text,
      "recipe_type": uploadVideo == true ? "Video" : "Written",
      "preparation_time": preparationTime.toString(),
      "status": 1,
      "cooking_time": cookingTime.toString(),
      "baking_time": bakingTime.toString(),
      "resting_time": restingTime.toString(),
      // "recipes_brand[]": brandForRecipeList.isEmpty ? [] : brandForRecipeList,
      "cover_photo":
          "users/${getUserId()}/recipes/" + recipeCoverImage.split("/").last,
      "description": recipeDescriptionController.text.toString(),
      "recipes_utensil[]": utensilsList.isEmpty ? [] : utensilsList,
    });
    if (brandController.length == 1) {
      if (brandController[0].brandName!.text.isNotEmpty) {
        formData.fields.add(MapEntry(
            'recipes_brands[0][title]', brandController[0].brandName!.text));
        formData.fields.add(MapEntry('recipes_brands[0][description]',
            brandController[0].brandDetails!.text));
      }
    } else {
      for (int i = 0; i < brandController.length; i++) {
        formData.fields.add(MapEntry(
            'recipes_brands[$i][title]', brandController[i].brandName!.text));
        formData.fields.add(MapEntry('recipes_brands[$i][description]',
            brandController[i].brandDetails!.text));
      }
    }

    for (int i = 0; i < ingredientsList.length; i++) {
      formData.fields.add(
          MapEntry('[ingredient][$i][qty]', "${ingredientsList[i].quantity}"));
      formData.fields.add(MapEntry(
          '[ingredient][$i][unit_id]', "${ingredientsList[i].unitList!.id}"));
      formData.fields.add(MapEntry(
          '[ingredient][$i][ingredient]', "${ingredientsList[i].ingredients}"));
    }
    if (uploadVideo == true) {
      formData.fields
          .add(MapEntry('videodescription', videoDescriptionController.text));
      formData.fields.add(MapEntry('video', videoUrl));
    } else {
      for (int i = 0; i < recipeStep.length; i++) {
        formData.fields.add(MapEntry(
            '[recipes_step][$i][file]',
            recipeStep[i].image == ""
                ? "null"
                : "users/${getUserId()}/recipes/" +
                    recipeStep[i].image!.split("/").last));

        formData.fields.add(MapEntry('[recipes_step][$i][description]',
            "${recipeStep[i].details!.text}"));
      }
    }
    print('Form field is ${formData.fields}');

    /// API Calling
    if (await statusChecker() == InternetConnectionStatus.connected) {
      addRecipeBloc.addRecipeDs(formData: formData);
      listenUpdateRecipe();
    } else {
      noInternetNavigator(context);
    }
  }

  /// Bottom Sheet Show Diet Category
  showCategory(
      {required String headerText, required List<DietCategoryList> list}) {
    showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Container(
              height: size.height * 0.35,
              decoration: ComponentConstraint.greyDecoration,
              child: Column(
                children: [
                  BottomSheetHeader(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    size: size,
                    text: headerText,
                  ),
                  Expanded(
                    child: Container(
                      decoration: ComponentConstraint.whiteDecoration,
                      child: ListView.builder(
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          itemCount: list.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () {
                                this.setState(() {
                                  if (headerText ==
                                      StringConstraint.dietCategory) {
                                    selectedDietCategory =
                                        list[index].name.toString();
                                    selectedDietCategoryId =
                                        list[index].id.toString();
                                  }
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  Navigator.pop(context);
                                });
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: size.width * 0.04,
                                    vertical: size.height * 0.01),
                                child: Text(list[index].name.toString(),
                                    style: TextStyle(
                                      fontSize: size.width * 0.045,
                                      fontFamily: AppFont.latoRegular,
                                      fontWeight: FontWeight.w500,
                                    )),
                              ),
                            );
                          }),
                    ),
                  ),
                ],
              ),
            );
          });
        });
  }

  /// Bottom Sheet Show Dish Type
  showDishType({required String headerText, required List<DishSortList> list}) {
    showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Container(
              height: size.height * 0.35,
              decoration: ComponentConstraint.greyDecoration,
              child: Column(
                children: [
                  BottomSheetHeader(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    size: size,
                    text: headerText,
                  ),
                  Expanded(
                    child: Container(
                      decoration: ComponentConstraint.whiteDecoration,
                      child: ListView.builder(
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          itemCount: list.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () {
                                this.setState(() {
                                  if (headerText == StringConstraint.dishType) {
                                    dishTypee = list[index].name.toString();
                                    dishTypeId = list[index].id.toString();
                                  }
                                  // if (headerText ==
                                  //     StringConstraint.cuisineType) {
                                  //   cuisineType = list[index];
                                  // }
                                  Navigator.pop(context);
                                });
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: size.width * 0.04,
                                    vertical: size.height * 0.01),
                                child: Text(list[index].name.toString(),
                                    style: TextStyle(
                                      fontSize: size.width * 0.045,
                                      fontFamily: AppFont.latoRegular,
                                      fontWeight: FontWeight.w500,
                                    )),
                              ),
                            );
                          }),
                    ),
                  ),
                ],
              ),
            );
          });
        });
  }

  /// Bottom Sheet cuisine type
  showCuisineType(
      {required String headerText,
      required List<CuisinesPreferenceList> list}) {
    showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Container(
              height: size.height * 0.35,
              decoration: ComponentConstraint.greyDecoration,
              child: Column(
                children: [
                  BottomSheetHeader(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    size: size,
                    text: headerText,
                  ),
                  Expanded(
                    child: Container(
                      decoration: ComponentConstraint.whiteDecoration,
                      child: ListView.builder(
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          itemCount: list.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () {
                                this.setState(() {
                                  if (headerText ==
                                      StringConstraint.cuisineType) {
                                    cuisineTypee = list[index].name.toString();
                                    cuisineTypeId = list[index].id.toString();
                                  }
                                  Navigator.pop(context);
                                });
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: size.width * 0.04,
                                    vertical: size.height * 0.01),
                                child: Text(list[index].name.toString(),
                                    style: TextStyle(
                                      fontSize: size.width * 0.045,
                                      fontFamily: AppFont.latoRegular,
                                      fontWeight: FontWeight.w500,
                                    )),
                              ),
                            );
                          }),
                    ),
                  ),
                ],
              ),
            );
          });
        });
  }

  /// draft Recipe API Call
  draftRecipeApiCall({status}) async {
    utensilsList.clear();
    brandForRecipeList.clear();
    for (int i = 0; i < utensilsController.length; i++) {
      if (utensilsController[i].text.isNotEmpty) {
        utensilsList.add(utensilsController[i].text);
      }
    }
    // for (int i = 0; i < brandsForRecipeController.length; i++) {
    //   if (brandsForRecipeController[i].text.isNotEmpty) {
    //     brandForRecipeList.add(brandsForRecipeController[i].text);
    //   }
    // }
    String lanCode = getLanguageName(recipeNameController.text);
    // final translator = GoogleTranslator();
    // Translation translation = await translator.translate(recipeNameController.text);
    // var lanCode = translation.sourceLanguage.name;
    // print("Language Code: $lanCode");

    FormData formData = FormData.fromMap({
      'id': widget.recipeId,
      "name": recipeNameController.text == ""
          ? null
          : recipeNameController.text.toString(),
      "diet_category":
          selectedDietCategoryId == "" ? 0 : selectedDietCategoryId,
      "portion_qty": portionQuantityController.text == ""
          ? null
          : portionQuantityController.text,
      "portion_type": portionId == "" ? 0 : portionId,
      "cuisine_type": cuisineTypeId == "" ? 0 : cuisineTypeId,
      "dish_type": dishTypeId == "" ? 0 : dishTypeId,
      "language": lanCode,
      "notes": finalNoteController.text == "" ? null : finalNoteController.text,
      "recipe_type": uploadVideo == true ? "Video" : "Written",
      "preparation_time":
          preparationTime.toString() == "" ? null : preparationTime.toString(),
      "cooking_time": cookingTime.toString(),
      "baking_time": bakingTime.toString(),
      "resting_time": restingTime.toString(),
      "status": 0,
      // "recipes_brand[]": brandForRecipeList.isEmpty ? [] : brandForRecipeList,
      "cover_photo": recipeCoverImage == ""
          ? null
          : "users/${getUserId()}/recipes/" + recipeCoverImage.split("/").last,
      "description": recipeDescriptionController.text.toString() == ""
          ? null
          : recipeDescriptionController.text.toString(),
      "recipes_utensil[]": utensilsList.isEmpty ? [] : utensilsList,
    });

    if (brandController.length == 1) {
      if (brandController[0].brandName!.text.isNotEmpty) {
        formData.fields.add(MapEntry(
            'recipes_brands[0][title]', brandController[0].brandName!.text));
        formData.fields.add(MapEntry('recipes_brands[0][description]',
            brandController[0].brandDetails!.text));
      }
    } else {
      for (int i = 0; i < brandController.length; i++) {
        formData.fields.add(MapEntry(
            'recipes_brands[$i][title]', brandController[i].brandName!.text));
        formData.fields.add(MapEntry('recipes_brands[$i][description]',
            brandController[i].brandDetails!.text));
      }
    }

    if (ingredientsList.length >= 3) {
      print("hh${ingredientsList.length}");
      print("dd");
      for (int i = 0; i < ingredientsList.length; i++) {
        formData.fields.add(MapEntry(
            '[ingredient][$i][qty]', "${ingredientsList[i].quantity}"));
        formData.fields.add(MapEntry(
            '[ingredient][$i][unit_id]', "${ingredientsList[i].unitList!.id}"));
        formData.fields.add(MapEntry('[ingredient][$i][ingredient]',
            "${ingredientsList[i].ingredients}"));
      }
    } else {
      print("ee");
    }
    if (uploadVideo == true) {
      formData.fields.add(MapEntry(
          'videodescription',
          videoDescriptionController.text == ""
              ? ""
              : videoDescriptionController.text));
      formData.fields.add(MapEntry(
          'video',
          videoName == ""
              ? ""
              : "users/${getUserId()}/recipes/videos/" + videoName));
    } else {
      for (int i = 0; i < recipeStep.length; i++) {
        formData.fields.add(MapEntry(
            '[recipes_step][$i][file]',
            recipeStep[i].image == ""
                ? "null"
                : "users/${getUserId()}/recipes/${recipeStep[i].image!.split("/").last}"));
        formData.fields.add(MapEntry('[recipes_step][$i][description]',
            "${recipeStep[i].details!.text}"));
      }
    }
    print("update recipe field is is ${formData.fields}");

    /// API Calling
    // if (await statusChecker() == InternetConnectionStatus.connected) {
    addRecipeBloc.addRecipeDs(formData: formData);
    listenUpdateRecipe();
    // } else {
    //   noInternetNavigator(context);
    // }
  }

  /// Bottom Sheet Show Portion Quantity
  showPortionQuantitySheet() {
    showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Container(
                height: size.height * 0.45,
                decoration: ComponentConstraint.greyDecoration,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BottomSheetHeader(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      size: size,
                      text: StringConstraint.portionQuantity,
                    ),
                    Container(
                      height: size.height * 0.28,
                      width: size.width,
                      decoration: ComponentConstraint.whiteDecoration,
                      child: Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: size.width * 0.03),
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: size.height * 0.02),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Text(
                                    "Qty",
                                    style: TextStyle(
                                        fontSize: size.width * 0.055,
                                        fontFamily: AppFont.latoRegular,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  Text(
                                    "Type",
                                    style: TextStyle(
                                        fontSize: size.width * 0.055,
                                        fontFamily: AppFont.latoRegular,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                SizedBox(
                                  width: size.width * 0.45,
                                  child: TextField(
                                    cursorColor: Colors.black,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      LengthLimitingTextInputFormatter(3),
                                      NoLeadingSpaceFormatter(),
                                      FilteringTextInputFormatter.deny(
                                          REGEX_EMOJI),
                                      FilteringTextInputFormatter.allow(RegExp(r"[0-9]") ),
                                    ],
                                    style: TextStyle(
                                        fontFamily: AppFont.textFieldFontStyle),
                                    controller: portionQuantityController,
                                    decoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: "Enter Qty(Ex.3)",
                                        hintStyle: ComponentConstraint
                                            .defaultHintTextStyle(),
                                        filled: true,
                                        focusedBorder: const OutlineInputBorder(
                                            borderSide: BorderSide(
                                                color: Colors.transparent))),
                                  ),
                                ),
                                SizedBox(
                                  width: size.width * 0.45,
                                  height: size.height * 0.15,
                                  child: LayoutBuilder(
                                      builder: (context, _constraint) {
                                    return Stack(
                                      children: [
                                        SizedBox(
                                          width: double.infinity,
                                          height: double.infinity,
                                          // margin: EdgeInsets.symmetric(
                                          //   vertical: _constraint.maxHeight * 0.02,
                                          // ),
                                          child: CarouselSlider.builder(
                                            options: CarouselOptions(
                                                height: _constraint.maxHeight,
                                                viewportFraction: (0.4 - 0.1),
                                                enlargeCenterPage: true,
                                                enableInfiniteScroll: false,
                                                // initialPage:int.parse(heightValue),
                                                initialPage: heightValue,
                                                scrollDirection: Axis.vertical,
                                                onPageChanged: (index, reason) {
                                                  heightValue = index;
                                                  // print(heightValue);
                                                  setState(() {});
                                                }),
                                            itemCount: StringListConstraint
                                                .servingTypeList.length,
                                            itemBuilder: (BuildContext context,
                                                    int itemIndex,
                                                    int pageViewIndex) =>
                                                SizedBox(
                                                    width: double.infinity,
                                                    child: LayoutBuilder(
                                                      builder:
                                                          (context, _cnst) {
                                                        return Center(
                                                          child: Text(
                                                              StringListConstraint
                                                                  .servingTypeList[
                                                                      itemIndex]
                                                                  .name
                                                                  .toString(),
                                                              maxLines: 1,
                                                              style: TextStyle(
                                                                fontSize: _cnst
                                                                        .maxWidth *
                                                                    0.1,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontFamily: AppFont
                                                                    .latoRegular,
                                                                color: pageViewIndex ==
                                                                        heightValue
                                                                    ? Colors
                                                                        .black
                                                                    : Colors
                                                                        .black54,
                                                              )),
                                                        );
                                                        // Column(
                                                        // children: [
                                                        //   Text(
                                                        //       StringListConstraint
                                                        //           .servingTypeList[
                                                        //       itemIndex]
                                                        //           .name
                                                        //           .toString(),
                                                        //       maxLines: 1,
                                                        //       style: TextStyle(
                                                        //         fontSize: _cnst
                                                        //             .maxWidth *
                                                        //             0.1,
                                                        //         fontWeight:
                                                        //         FontWeight
                                                        //             .bold,
                                                        //         fontFamily: AppFont
                                                        //             .latoRegular,
                                                        //         color: pageViewIndex ==
                                                        //             heightValue
                                                        //             ? Colors.black
                                                        //             : Colors
                                                        //             .black54,
                                                        //       )),
                                                        // Container(
                                                        //   color: Colors.deepPurple,
                                                        //     height: _cnst
                                                        //         .maxHeight *
                                                        //         0.04),
                                                        // Container(
                                                        //     height: _cnst
                                                        //         .maxHeight *
                                                        //         0.08,
                                                        //     width:
                                                        //     _cnst.maxWidth *
                                                        //         0.58,
                                                        //     color:
                                                        //     Colors.black54),
                                                        //   ],
                                                        // );
                                                      },
                                                    )),
                                          ),
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Container(
                                              height: size.height * 0.03,
                                            ),
                                            Center(
                                              child: Container(
                                                  height: size.height * 0.003,
                                                  width: size.width * 0.3,
                                                  color: Colors.black54),
                                            ),
                                          ],
                                        ),
                                      ],
                                    );
                                  }),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    buildButton(
                      size: size,
                      fontSize: 0.05,
                      heightSize: 0.06,
                      widthSize: 0.9,
                      text: StringConstraint.apply,
                      onTap: () {
                        this.setState(() {
                          selectedPortionQuantity =
                              "${portionQuantityController.text} ${portionQuantityController.text == "1" ? StringListConstraint.servingTypeList[heightValue].name!.substring(0, StringListConstraint.servingTypeList[heightValue].name!.length - 1) : StringListConstraint.servingTypeList[heightValue].name}";
                          portionId = StringListConstraint
                              .servingTypeList[heightValue].id
                              .toString();
                        });
                        FocusManager.instance.primaryFocus?.unfocus();
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
            );
          });
        });
  }

  /// Bottom Sheet Show  Getting Time
  cookingCalculatorBottomSheet({required String headerText}) {
    showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Container(
                height: size.height * 0.45,
                decoration: ComponentConstraint.greyDecoration,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BottomSheetHeader(
                      onTap: () {
                        setState(() {
                          if (headerText == StringConstraint.preparation) {
                            if (preparationTime != 0) {
                              preparationHrs = 0;
                              preparationMin = 0;
                            }
                          }
                          if (headerText == StringConstraint.cooking) {
                            cookingTimeHrs = 0;
                            cookingTimeMin = 0;
                          }
                          if (headerText == StringConstraint.baking) {
                            bakingTimeHrs = 0;
                            bakingTimeMin = 0;
                          }
                          if (headerText == StringConstraint.resting) {
                            restingTimeHrs = 0;
                            restingTimeMin = 0;
                          }
                        });
                        Navigator.pop(context);
                      },
                      size: size,
                      text: "Total ${headerText} Time",
                    ),
                    Container(
                      height: size.height * 0.28,
                      width: size.width,
                      decoration: ComponentConstraint.whiteDecoration,
                      child: Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: size.width * 0.03),
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: size.height * 0.02),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Text(
                                    "Hrs",
                                    style: TextStyle(
                                        fontSize: size.width * 0.055,
                                        fontFamily: AppFont.cooperMdBT,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  Text(
                                    "Mins",
                                    style: TextStyle(
                                        fontSize: size.width * 0.055,
                                        fontFamily: AppFont.cooperMdBT,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                SizedBox(
                                  width: size.width * 0.45,
                                  height: size.height * 0.15,
                                  child: LayoutBuilder(
                                      builder: (context, _constraint) {
                                    return Stack(
                                      children: [
                                        SizedBox(
                                          width: double.infinity,
                                          height: double.infinity,
                                          child: CarouselSlider.builder(
                                            options: CarouselOptions(
                                                height: _constraint.maxHeight,
                                                viewportFraction: (0.4 - 0.1),
                                                enlargeCenterPage: true,
                                                enableInfiniteScroll: false,
                                                initialPage: headerText ==
                                                        StringConstraint
                                                            .preparation
                                                    ? preparationHrs
                                                    : headerText ==
                                                            StringConstraint
                                                                .cooking
                                                        ? cookingTimeHrs
                                                        : headerText ==
                                                                StringConstraint
                                                                    .baking
                                                            ? bakingTimeHrs
                                                            : restingTimeHrs,
                                                scrollDirection: Axis.vertical,
                                                onPageChanged: (index, reason) {
                                                  setState(() {
                                                    if (headerText ==
                                                        StringConstraint
                                                            .preparation) {
                                                      preparationHrs = index;
                                                    }
                                                    if (headerText ==
                                                        StringConstraint
                                                            .cooking) {
                                                      cookingTimeHrs = index;
                                                    }
                                                    if (headerText ==
                                                        StringConstraint
                                                            .baking) {
                                                      bakingTimeHrs = index;
                                                    }
                                                    if (headerText ==
                                                        StringConstraint
                                                            .resting) {
                                                      restingTimeHrs = index;
                                                    }

                                                    // cookingTimeHrs = index;
                                                  });
                                                }),
                                            itemCount: 13,
                                            itemBuilder: (BuildContext context,
                                                    int itemIndex,
                                                    int pageViewIndex) =>
                                                SizedBox(
                                                    width: double.infinity,
                                                    child: LayoutBuilder(
                                                      builder:
                                                          (context, _cnst) {
                                                        return Center(
                                                          child: Text(
                                                              itemIndex
                                                                  .toString(),
                                                              maxLines: 1,
                                                              style: TextStyle(
                                                                fontSize: _cnst
                                                                        .maxWidth *
                                                                    0.1,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontFamily: AppFont
                                                                    .latoRegular,
                                                                color: pageViewIndex ==
                                                                        (headerText == StringConstraint.preparation
                                                                            ? preparationHrs
                                                                            : headerText == StringConstraint.cooking
                                                                                ? cookingTimeHrs
                                                                                : headerText == StringConstraint.baking
                                                                                    ? bakingTimeHrs
                                                                                    : restingTimeHrs)
                                                                    ? Colors.black
                                                                    : Colors.black38,
                                                              )),
                                                        );
                                                      },
                                                    )),
                                          ),
                                        ),
                                        Column(
                                          children: [
                                            Container(
                                              height: size.height * 0.085,
                                            ),
                                            Container(
                                                height: size.height * 0.003,
                                                width: size.width * 0.15,
                                                color: Colors.black54),
                                          ],
                                        ),
                                      ],
                                    );
                                  }),
                                ),
                                SizedBox(
                                  width: size.width * 0.45,
                                  height: size.height * 0.15,
                                  child: LayoutBuilder(
                                      builder: (context, _constraint) {
                                    return Stack(
                                      children: [
                                        SizedBox(
                                          width: double.infinity,
                                          height: double.infinity,
                                          child: CarouselSlider.builder(
                                            options: CarouselOptions(
                                                height: _constraint.maxHeight,
                                                viewportFraction: (0.4 - 0.1),
                                                enlargeCenterPage: true,
                                                enableInfiniteScroll: false,
                                                initialPage: headerText ==
                                                        StringConstraint
                                                            .preparation
                                                    ? preparationMin
                                                    : headerText ==
                                                            StringConstraint
                                                                .cooking
                                                        ? cookingTimeMin
                                                        : headerText ==
                                                                StringConstraint
                                                                    .baking
                                                            ? bakingTimeMin
                                                            : restingTimeMin,
                                                scrollDirection: Axis.vertical,
                                                onPageChanged: (index, reason) {
                                                  if (headerText ==
                                                      StringConstraint
                                                          .preparation) {
                                                    preparationMin = index;
                                                  }
                                                  if (headerText ==
                                                      StringConstraint
                                                          .cooking) {
                                                    cookingTimeMin = index;
                                                  }
                                                  if (headerText ==
                                                      StringConstraint.baking) {
                                                    bakingTimeMin = index;
                                                  }
                                                  if (headerText ==
                                                      StringConstraint
                                                          .resting) {
                                                    restingTimeMin = index;
                                                  }
                                                  setState(() {});
                                                }),
                                            itemCount: 61,
                                            itemBuilder: (BuildContext context,
                                                    int itemIndex,
                                                    int pageViewIndex) =>
                                                SizedBox(
                                                    width: double.infinity,
                                                    child: LayoutBuilder(
                                                      builder:
                                                          (context, _cnst) {
                                                        return Center(
                                                          child: Text(
                                                            itemIndex
                                                                .toString(),
                                                            maxLines: 1,
                                                            style: TextStyle(
                                                              fontSize: _cnst
                                                                      .maxWidth *
                                                                  0.1,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontFamily: AppFont
                                                                  .latoRegular,
                                                              color: pageViewIndex ==
                                                                      (headerText == StringConstraint.preparation
                                                                          ? preparationMin
                                                                          : headerText == StringConstraint.cooking
                                                                              ? cookingTimeMin
                                                                              : headerText == StringConstraint.baking
                                                                                  ? bakingTimeMin
                                                                                  : restingTimeMin)
                                                                  ? Colors.black
                                                                  : Colors.black38,
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    )),
                                          ),
                                        ),
                                        Column(
                                          children: [
                                            Container(
                                              height: size.height * 0.085,
                                            ),
                                            Container(
                                                height: size.height * 0.003,
                                                width: size.width * 0.15,
                                                color: Colors.black54),
                                          ],
                                        ),
                                      ],
                                    );
                                  }),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    buildButton(
                      size: size,
                      fontSize: 0.05,
                      heightSize: 0.06,
                      widthSize: 0.9,
                      text: StringConstraint.apply,
                      onTap: () {
                        this.setState(() {
                          if (headerText == StringConstraint.preparation) {
                            preparationTime =
                                ((preparationHrs * 60) + preparationMin);
                          }
                          if (headerText == StringConstraint.cooking) {
                            cookingTime =
                                ((cookingTimeHrs * 60) + cookingTimeMin);
                          }
                          if (headerText == StringConstraint.baking) {
                            bakingTime =
                                ((bakingTimeHrs * 60) + bakingTimeMin);
                          }
                          if (headerText == StringConstraint.resting) {
                            restingTime =
                                ((restingTimeHrs * 60) + restingTimeMin);
                          }
                        });
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
            );
          });
        });
  }

  showBottomSheet({required String headerText, required String subText}) {
    showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Container(
                height: size.height * 0.9,
                decoration: ComponentConstraint.greyDecoration,
                child: Column(
                  children: [
                    BottomSheetHeader(
                        size: size,
                        onTap: () {
                          AppUtils.instance.popScreen(context);
                        },
                        text: headerText),
                    Expanded(
                      child: Container(
                        width: size.width,
                        decoration: ComponentConstraint.whiteDecoration,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.03),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: size.height * 0.02),
                                  child: Text(
                                    subText == StringConstraint.ingredients
                                        ? "${subText} Brands"
                                        : subText,
                                    style: TextStyle(
                                        fontFamily: AppFont.cooperMdBT,
                                        fontSize: size.width * 0.045),
                                  ),
                                ),
                                Column(
                                  children: [
                                    ListView.builder(
                                        shrinkWrap: true,
                                        physics: const BouncingScrollPhysics(),
                                        itemCount: subText ==
                                                StringConstraint.ingredients
                                            ? brandsForRecipeController.length
                                            : utensilsController.length,
                                        itemBuilder: (context, index) {
                                          return Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: size.height * 0.01),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                SizedBox(
                                                  width: size.width * 0.85,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                    child: TextField(
                                                      cursorColor: Colors.black,
                                                      keyboardType:
                                                          TextInputType.text,
                                                      inputFormatters: [
                                                        LengthLimitingTextInputFormatter(20),
                                                        NoLeadingSpaceFormatter(),
                                                        FilteringTextInputFormatter.deny(REGEX_EMOJI),
                                                      ],
                                                      style: TextStyle(
                                                          fontFamily: AppFont
                                                              .textFieldFontStyle),
                                                      controller: subText ==
                                                              StringConstraint
                                                                  .ingredients
                                                          ? brandsForRecipeController[
                                                              index]
                                                          : utensilsController[
                                                              index],
                                                      decoration:
                                                          InputDecoration(
                                                        border:
                                                            InputBorder.none,
                                                        hintText: subText ==
                                                                StringConstraint
                                                                    .ingredients
                                                            ? "Brands For Recipe"
                                                            : headerText,
                                                        hintStyle:
                                                            ComponentConstraint
                                                                .defaultHintTextStyle(),
                                                        filled: true,
                                                        suffixIcon:
                                                            ComponentConstraint
                                                                .editIcon(size),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Visibility(
                                                    visible:
                                                        brandsForRecipeController
                                                                    .length >
                                                                1
                                                            ? true
                                                            : false,
                                                    child: InkWell(
                                                        onTap: () {
                                                          setState(() {
                                                            if (subText ==
                                                                StringConstraint
                                                                    .ingredients) {
                                                              brandsForRecipeController
                                                                  .removeAt(
                                                                      index);
                                                            } else {
                                                              utensilsController
                                                                  .removeAt(
                                                                      index);
                                                            }
                                                          });
                                                        },
                                                        child: Icon(
                                                          Icons.remove_circle,
                                                          color: AppColors
                                                              .appRedColor,
                                                        ))),
                                              ],
                                            ),
                                          );
                                        }),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          bottom: size.height * 0.015),
                                      child: SizedBox(
                                        height: size.height * 0.07,
                                        width: size.width * 0.9,
                                        child: buildButton(
                                          size: size,
                                          fontSize: 0.05,
                                          heightSize: 0.06,
                                          widthSize: 0.9,
                                          text: subText ==
                                                  StringConstraint.ingredients
                                              ? StringConstraint.addMoreBrand
                                              : StringConstraint
                                                  .addMoreUtensils,
                                          onTap: () {
                                            setState(() {
                                              if (subText ==
                                                  StringConstraint
                                                      .ingredients) {
                                                brandsForRecipeController.add(
                                                    TextEditingController());
                                              } else {
                                                // print(
                                                //     "FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF");
                                                utensilsController.add(
                                                    TextEditingController());
                                              }
                                            });
                                          },
                                          icon: true,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    buildButton(
                      size: size,
                      fontSize: 0.05,
                      heightSize: 0.06,
                      widthSize: 0.9,
                      text: StringConstraint.save,
                      onTap: () {
                        this.setState(() {
                          Navigator.pop(context);
                        });
                      },
                    ),
                  ],
                ),
              ),
            );
          });
        });
  }

  ///Utensils & Brands for Recipe Validation
  utensilsAndBrands({required bool value}) {
    for (int i = 0; i < brandsForRecipeController.length; i++) {
      if (brandsForRecipeController[i].text.isEmpty) {
        value == true
            ? StringConstraint.selectBrandsForRecipe.showToast(context)
            : "";
        return true;
      }
    }
    for (int i = 0; i < utensilsController.length; i++) {
      if (utensilsController[i].text.isEmpty) {
        value == true ? StringConstraint.selectUtensils.showToast(context) : "";
        return true;
      }
    }
    return false;
  }

  ///Ingredients Validation
  addDataIntoIngredients({required bool value}) {
    for (int i = 0; i < ingredientsController.length; i++) {
      if (quantityController[i].text.isEmpty ||
          quantityController[i].text.length < 1) {
        value == true ? "Add a Qty Value".showToast(context) : "";

        return true;
      }
      if (StringListConstraint.unitListType[i].name == null) {
        value == true ? "Select Ingredients Unit".showToast(context) : "";

        return true;
      }
      if (ingredientsController[i].text.isEmpty ||
          ingredientsController[i].text.length < 1) {
        value == true ? "Add a Ingredients Value".showToast(context) : "";
        return true;
      }
    }
    return false;
  }

  ///Recipe Step Validation
  addRecipeStep({required bool value}) {
    // print("::::::::::::${recipeStep[0].details == null}${recipeStep[0].details!.text == ""}:::::::::::::");
    for (int i = 0; i < recipeStep.length; i++) {
      if (recipeStep[i].details!.text.isEmpty) {
        value == true
            ? ""
            //StringConstraint.selectStepDetail.showToast(context)
            : "";
        return true;
      }
      // if (recipeStep[i].image == "") {
      //   value == false
      //       ? StringConstraint.selectStepPhoto.showToast(context)
      //       : "";
      //   return true;
      // }
    }
    return false;
  }

  ///Recipe Brand Validation
  brandsValidation({required bool value}) {
    if (brandController.length == 1) {
      print("1");
      if (brandController[0].brandDetails!.text.isNotEmpty) {
        print("2");

        if (brandController[0].brandName!.text.isEmpty) {
          print("3");

          value == true
              ? StringConstraint.brandNameValidation.showToast(context)
              : "";
          return false;
        } else {
          print("4");

          return true;
        }
      } else {
        return true;
      }
    } else {
      for (int i = 0; i < brandController.length; i++) {
        print("5");

        if (brandController[i].brandName!.text.isEmpty) {
          print("6");

          value == true
              ? StringConstraint.brandNameMultiValidation.showToast(context)
              : "";
          return false;
        }
      }
      return true;
    }
  }

  showIngredientsSheet() {
    showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Container(
                height: size.height * 0.9,
                decoration: ComponentConstraint.greyDecoration,
                child: Column(
                  children: [
                    BottomSheetHeader(
                        size: size,
                        onTap: () {
                          AppUtils.instance.popScreen(context);
                        },
                        text: "All ${StringConstraint.ingredients}"),
                    Expanded(
                      child: Container(
                        width: size.width,
                        decoration: ComponentConstraint.whiteDecoration,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.03),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: size.height * 0.02),
                                  child: Text(
                                    StringConstraint.ingredients,
                                    style: TextStyle(
                                        fontFamily: AppFont.cooperMdBT,
                                        fontSize: size.width * 0.045),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: size.height * 0.01),
                                  child: ListView.builder(
                                      physics: const BouncingScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: quantityController.length,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: EdgeInsets.only(
                                              bottom: size.height * 0.02),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceAround,
                                            children: [
                                              Container(
                                                width: size.width * 0.85,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  boxShadow: [
                                                    const BoxShadow(
                                                      color: Colors.black54,
                                                      blurRadius: 2.0,
                                                    ),
                                                  ],
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical:
                                                          size.height * 0.01),
                                                  child: Column(
                                                    children: [
                                                      Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    size.width *
                                                                        0.01),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            /// Quantity Text Field
                                                            SizedBox(
                                                              width:
                                                                  size.width *
                                                                      0.3,
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10),
                                                                child:
                                                                    TextField(
                                                                  cursorColor:
                                                                      Colors
                                                                          .black,
                                                                  keyboardType: const TextInputType
                                                                          .numberWithOptions(
                                                                      decimal:
                                                                          true),
                                                                  style: ProfileConstraint
                                                                      .searchTextStyle(
                                                                          size),

                                                                  controller:
                                                                      quantityController[
                                                                          index],
                                                                  inputFormatters: <
                                                                      TextInputFormatter>[
                                                                    LengthLimitingTextInputFormatter(5),
                                                                    FilteringTextInputFormatter.deny(REGEX_EMOJI),
                                                                    FilteringTextInputFormatter.allow(RegExp(r"[0-9./]") ),
                                                                  ],
                                                                  decoration:
                                                                      InputDecoration(
                                                                    border:
                                                                        InputBorder
                                                                            .none,
                                                                    hintText:
                                                                        "Qty(Ex.3)",
                                                                    hintStyle:
                                                                        ComponentConstraint
                                                                            .defaultHintTextStyle(),
                                                                    filled:
                                                                        true,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            Container(
                                                              height:
                                                                  size.height *
                                                                      0.06,
                                                              decoration: BoxDecoration(
                                                                  color: Colors
                                                                      .grey
                                                                      .shade200,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              10)),
                                                              width:
                                                                  size.width *
                                                                      0.5,
                                                              child: Center(
                                                                child:
                                                                    DropdownButton<
                                                                        UnitList>(
                                                                  isExpanded:
                                                                      true,
                                                                  isDense: true,
                                                                  underline:
                                                                      Container(),
                                                                  hint: const Text(
                                                                      "   ${"Select Unit"}"),
                                                                  value: StringListConstraint
                                                                              .unitListType[
                                                                                  index]
                                                                              .name ==
                                                                          null
                                                                      ? null
                                                                      : StringListConstraint
                                                                              .unitListType[
                                                                          index],
                                                                  onChanged:
                                                                      (UnitList?
                                                                          newValue) {
                                                                    // print(newValue);
                                                                    setState(
                                                                        () {
                                                                      StringListConstraint
                                                                              .unitListType[index] =
                                                                          newValue!;
                                                                    });
                                                                  },
                                                                  items: StringListConstraint
                                                                      .unitList
                                                                      .map((UnitList
                                                                          user) {
                                                                    return new DropdownMenuItem<
                                                                        UnitList>(
                                                                      value:
                                                                          user,
                                                                      child:
                                                                          new Text(
                                                                        "   " +
                                                                            user.name.toString(),
                                                                        style: const TextStyle(
                                                                            color:
                                                                                Colors.black),
                                                                      ),
                                                                    );
                                                                  }).toList(),
                                                                ),
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets.only(
                                                            top: size.height *
                                                                0.01,
                                                            right: size.width *
                                                                0.01,
                                                            left: size.width *
                                                                0.01),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(15),
                                                          child: TextField(
                                                            textCapitalization:
                                                                TextCapitalization
                                                                    .sentences,
                                                            cursorColor:
                                                                Colors.black,
                                                            keyboardType:
                                                                TextInputType
                                                                    .text,
                                                            inputFormatters: [
                                                              LengthLimitingTextInputFormatter(50),
                                                              NoLeadingSpaceFormatter(),
                                                              FilteringTextInputFormatter.deny(REGEX_EMOJI),
                                                            ],
                                                            style: ProfileConstraint
                                                                .searchTextStyle(
                                                                    size),
                                                            controller:
                                                                ingredientsController[
                                                                    index],
                                                            decoration:
                                                                InputDecoration(
                                                              border:
                                                                  InputBorder
                                                                      .none,
                                                              hintText:
                                                                  StringConstraint
                                                                      .ingredients,
                                                              hintStyle:
                                                                  ComponentConstraint
                                                                      .defaultHintTextStyle(),
                                                              filled: true,
                                                            ),
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              Visibility(
                                                  visible: quantityController
                                                              .length >
                                                          3
                                                      ? true
                                                      : false,
                                                  child: InkWell(
                                                      onTap: () {
                                                        setState(() {
                                                          quantityController
                                                              .removeAt(index);
                                                          StringListConstraint
                                                              .unitListType
                                                              .removeAt(index);
                                                          ingredientsController
                                                              .removeAt(index);
                                                        });
                                                      },
                                                      child: Icon(
                                                        Icons.remove_circle,
                                                        color: AppColors
                                                            .appRedColor,
                                                      ))),
                                            ],
                                          ),
                                        );
                                      }),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                      bottom: size.height * 0.015),
                                  child: SizedBox(
                                    height: size.height * 0.07,
                                    width: size.width * 0.9,
                                    child: buildButton(
                                      size: size,
                                      fontSize: 0.05,
                                      heightSize: 0.06,
                                      widthSize: 0.9,
                                      text: StringConstraint.addMoreIngredients,
                                      onTap: () {
                                        setState(() {
                                          quantityController
                                              .add(TextEditingController());
                                          // StringListConstraint.unitListType.add();
                                          ingredientsController
                                              .add(TextEditingController());
                                          StringListConstraint.unitListType
                                              .add(UnitList());
                                        });
                                      },
                                      icon: true,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    buildButton(
                      size: size,
                      fontSize: 0.05,
                      heightSize: 0.06,
                      widthSize: 0.9,
                      text: StringConstraint.save,
                      onTap: () {
                        this.setState(() {
                          ingredientsList.clear();
                          if (addDataIntoIngredients(value: true) == false) {
                            for (int i = 0;
                                i < ingredientsController.length;
                                i++) {
                              ingredientsList.add(Ingredients(
                                  ingredients: ingredientsController[i].text,
                                  quantity: quantityController[i].text,
                                  unitList:
                                      StringListConstraint.unitListType[i]));
                            }
                            Navigator.pop(context);
                          }
                        });
                      },
                    ),
                  ],
                ),
              ),
            );
          });
        });
  }

  showBrandsSheet() {
    showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context2) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Container(
                height: size.height * 0.9,
                decoration: ComponentConstraint.greyDecoration,
                child: Column(
                  children: [
                    BottomSheetHeader(
                        size: size,
                        onTap: () {
                          AppUtils.instance.popScreen(context);
                        },
                        text: StringConstraint.addBrands),
                    Expanded(
                      child: Container(
                        width: size.width,
                        decoration: ComponentConstraint.whiteDecoration,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.03),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: size.height * 0.02),
                                  child: Text(
                                    StringConstraint.brands,
                                    style: TextStyle(
                                        fontFamily: AppFont.cooperMdBT,
                                        fontSize: size.width * 0.045),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: size.height * 0.01),
                                  child: ListView.builder(
                                      physics: const BouncingScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: brandController.length,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: EdgeInsets.only(
                                              bottom: size.height * 0.02),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceAround,
                                            children: [
                                              Container(
                                                width: size.width * 0.85,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  boxShadow: const [
                                                    BoxShadow(
                                                      color: Colors.black54,
                                                      blurRadius: 2.0,
                                                    ),
                                                  ],
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical:
                                                          size.height * 0.01),
                                                  child: Column(
                                                    children: [
                                                      Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    size.width *
                                                                        0.01),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          child: TextField(
                                                            textCapitalization:
                                                                TextCapitalization
                                                                    .sentences,
                                                            cursorColor:
                                                                Colors.black,
                                                            inputFormatters: [
                                                              LengthLimitingTextInputFormatter(20),
                                                              NoLeadingSpaceFormatter(),
                                                              FilteringTextInputFormatter.deny(REGEX_EMOJI),
                                                            ],
                                                            style: ProfileConstraint
                                                                .searchTextStyle(
                                                                    size),
                                                            controller:
                                                                brandController[
                                                                        index]
                                                                    .brandName,
                                                            decoration:
                                                                InputDecoration(
                                                              border:
                                                                  InputBorder
                                                                      .none,
                                                              hintText:
                                                                  "Brand Name",
                                                              hintStyle:
                                                                  ComponentConstraint
                                                                      .defaultHintTextStyle(),
                                                              filled: true,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets.only(
                                                            top: size.height *
                                                                0.01,
                                                            right: size.width *
                                                                0.01,
                                                            left: size.width *
                                                                0.01),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(15),
                                                          child: TextField(
                                                            textCapitalization:
                                                                TextCapitalization
                                                                    .sentences,
                                                            cursorColor:
                                                                Colors.black,
                                                            inputFormatters: [
                                                              LengthLimitingTextInputFormatter(100),
                                                              NoLeadingSpaceFormatter(),
                                                              FilteringTextInputFormatter.deny(REGEX_EMOJI),
                                                            ],
                                                            keyboardType:
                                                                TextInputType
                                                                    .text,
                                                            style: ProfileConstraint
                                                                .searchTextStyle(
                                                                    size),
                                                            controller:
                                                                brandController[
                                                                        index]
                                                                    .brandDetails,
                                                            decoration:
                                                                InputDecoration(
                                                              border:
                                                                  InputBorder
                                                                      .none,
                                                              hintText:
                                                                  "Brand Detail",
                                                              hintStyle:
                                                                  ComponentConstraint
                                                                      .defaultHintTextStyle(),
                                                              filled: true,
                                                            ),
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              Visibility(
                                                  visible:
                                                      brandController.length > 1
                                                          ? true
                                                          : false,
                                                  child: InkWell(
                                                      onTap: () {
                                                        setState(() {
                                                          brandController
                                                              .removeAt(index);
                                                        });
                                                      },
                                                      child: Icon(
                                                        Icons.remove_circle,
                                                        color: AppColors
                                                            .appRedColor,
                                                      ))),
                                            ],
                                          ),
                                        );
                                      }),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                      bottom: size.height * 0.015),
                                  child: SizedBox(
                                    height: size.height * 0.07,
                                    width: size.width * 0.9,
                                    child: buildButton(
                                      size: size,
                                      fontSize: 0.05,
                                      heightSize: 0.06,
                                      widthSize: 0.9,
                                      text: StringConstraint.addMoreBrand,
                                      onTap: () {
                                        setState(() {
                                          brandController.add(RecipeBrands(
                                              brandName:
                                                  TextEditingController(),
                                              brandDetails:
                                                  TextEditingController()));
                                        });
                                      },
                                      icon: true,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    buildButton(
                      size: size,
                      fontSize: 0.05,
                      heightSize: 0.06,
                      widthSize: 0.9,
                      text: StringConstraint.save,
                      onTap: () {
                        // StringConstraint.brandNameValidation.showToast(context);
                        if (brandsValidation(value: true) == true) {
                          this.setState(() {
                            Navigator.pop(context);
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          });
        });
  }

  ///Image Or Gallery Bottom Sheet
  chooseFromGalleryOrCamera(String pass) {
    return showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Container(
              height: size.height * 0.23,
              decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(15),
                      topLeft: Radius.circular(15))),
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                child: Column(
                  children: [
                    BottomSheetHeader(
                      text: StringConstraint.chooseFrom,
                      size: size,
                      onTap: () {
                        Navigator.pop(context);
                      },
                      showFilterIcon: false,
                    ),
                    Container(
                      height: size.height,
                      width: size.width,
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              if (pass == "cover") {
                                addImageFunction(0, "cover");
                                AppUtils.instance.popScreen(context);
                              } else if (pass == "list") {
                                addImageFunction(0, "list");
                                AppUtils.instance.popScreen(context);
                              }
                            },
                            child: SizedBox(
                              height: size.height * 0.05,
                              width: size.width * 0.33,
                              child: ListTile(
                                title: Icon(
                                  Icons.photo_outlined,
                                  size: size.width * 0.075,
                                  color: Colors.black,
                                ),
                                trailing: Text(
                                  StringConstraint.gallery,
                                  style: TextStyle(
                                      fontSize: size.width * 0.045,
                                      fontFamily: AppFont.latoRegular,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: size.height * 0.01,
                          ),
                          InkWell(
                            onTap: () {
                              if (pass == "cover") {
                                addImageFunction(1, "cover");
                                AppUtils.instance.popScreen(context);
                              } else if (pass == "list") {
                                addImageFunction(1, "list");
                                AppUtils.instance.popScreen(context);
                              }
                            },
                            child: SizedBox(
                              height: size.height * 0.05,
                              width: size.width * 0.345,
                              child: ListTile(
                                title: Icon(Icons.camera_alt_outlined,
                                    size: size.width * 0.075,
                                    color: Colors.black),
                                trailing: Text(StringConstraint.camera,
                                    style: TextStyle(
                                        fontSize: size.width * 0.045,
                                        fontFamily: AppFont.latoRegular,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            );
          });
        });
  }

  getUserSelectedImage(ImageSource imageSource) async {
    try {
      final ImagePicker _picker = ImagePicker();
      final pickedFile =
          await _picker.pickImage(source: imageSource, imageQuality: 100);
      CroppedFile? _croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedFile!.path,
        compressFormat: ImageCompressFormat.png,
        cropStyle: CropStyle.rectangle,
        aspectRatioPresets: [
          CropAspectRatioPreset.square,
          CropAspectRatioPreset.ratio3x2,
          CropAspectRatioPreset.original,
          CropAspectRatioPreset.ratio4x3,
          CropAspectRatioPreset.ratio16x9
        ],
        uiSettings: [
          AndroidUiSettings(
              toolbarTitle: 'Crop Your Image',
              toolbarColor: AppColors.lightGrey,
              toolbarWidgetColor: Colors.black,
              initAspectRatio: CropAspectRatioPreset.ratio16x9),
          IOSUiSettings(
            // aspectRatioLockEnabled: false,
            // aspectRatioLockDimensionSwapEnabled: false,
            title: 'Crop Your Image',
            // aspectRatioPickerButtonHidden: false,
            // showCancelConfirmationDialog: true,
          )
        ],
      );
      return _croppedFile;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  addImageFunction(int i, String add) async {
    try {
      if (i == 0) {
        CroppedFile imageData = await getUserSelectedImage(ImageSource.gallery);
        if (imageData != null) {
          // print(":::::::::::::${imageData.path}");

          if (add == "cover") {
            setState(() {
              // print(":::::::::::::$recipeCoverImage");
              imageName = imageData.path.split("/").last;
              recipeCoverImage = "users/${getUserId()}/recipes/" + imageName;

              // print("FFFFFFFFFFFFFFF${imageName}");
              uploadImageBloc.uploadImageDs(
                  key: "users/${getUserId()}/recipes/" + imageName,
                  contentType: "image/png");
              setState(() {
                listenUploadImage(imageData.path, "CoverImage");
              });
              setState(() {});
            });
          } else if (add == "list") {
            setState(() {
              recipeStep[selectedIndex].image =
                  "users/${getUserId()}/recipes/" +
                      imageData.path.split('/').last;
              // print(
              //     "recipe list data is ${recipeStep[selectedIndex].image?.split("/").last}");
              uploadImageBloc.uploadImageDs(
                  key: "users/${getUserId()}/recipes/" +
                      imageData.path.split('/').last,
                  contentType: "image/png");
            });
            setState(() {
              listenUploadImage(imageData.path, "RecipeImage");
            });
          }
        } else {
          "Something Went Wrong".showToast(context);
        }
      } else if (i == 1) {
        CroppedFile imageData = await getUserSelectedImage(ImageSource.camera);
        if (imageData != null) {
          if (add == "cover") {
            setState(() {
              imageName = recipeCoverImage.split("/").last;
              // print("FFFFFFFFFFFFFFF${imageName}");
              recipeCoverImage = "users/${getUserId()}/recipes/" + imageName;

              uploadImageBloc.uploadImageDs(
                  key: "users/${getUserId()}/recipes/" + imageName,
                  contentType: "image/png");
              listenUploadImage(imageData.path, "CoverImage");
            });
          } else if (add == "list") {
            setState(() {
              recipeStep[selectedIndex].image = imageData.path;
              // print(
              //     "recipe list data is ${recipeStep[selectedIndex].image
              //         ?.split("/")
              //         .last}");
              uploadImageBloc.uploadImageDs(
                  key: "users/${getUserId()}/recipes/" +
                      recipeStep[selectedIndex].image!.split("/").last,
                  contentType: "image/png");
              listenUploadImage(imageData.path, "RecipeImage");
            });
          } else {
            "Something Went Wrong".showToast(context);
          }
        }
      }
    } catch (e) {
      "Something Went Wrong".showToast(context);
      debugPrint(e.toString());
    }
  }

  /// draft show dialog
  recipeDraft() {
    return showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        context: context,
        builder: (context) {
          Size size = MediaQuery.of(context).size;
          return Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.035, vertical: size.height * 0.15),
              child: Container(
                  height: size.height * 0.6,
                  decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(15))),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.035,
                        vertical: size.height * 0.025),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: size.height * 0.25,
                          width: size.width,
                          child: Image.asset(ImageConstraint.drawerFood),
                        ),
                        SizedBox(
                          height: size.height * 0.06,
                        ),
                        Text(
                          StringConstraint.saveRecipeDraft,
                          style: TextStyle(
                              fontSize: size.width * 0.055,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontFamily: AppFont.loraRegular),
                        ),
                        SizedBox(
                          height: size.height * 0.01,
                        ),
                        Text(
                          "Hi ${getUserName2() == "" ? "foodie" : getUserName2()}${StringConstraint.saveRecipeText}",
                          textAlign: TextAlign.justify,
                          style: TextStyle(
                              fontSize: size.width * 0.04,
                              fontWeight: FontWeight.bold,
                              color: Colors.black54,
                              fontFamily: AppFont.loraRegular),
                        ),
                        SizedBox(
                          height: size.height * 0.03,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            InkWell(
                              onTap: () {
                                Provider.of<HomeTabController>(context,
                                        listen: false)
                                    .changeProductTab(Tabs.home, 0);
                                AppUtils.instance.pushScreen(
                                    context, const MainHomeScreen(),
                                    isRemoveUntil: true);
                                //AppUtils.instance.popScreen(context);
                                // AppUtils.instance.popScreen(context);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: AppColors.appRedColor),
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(10))),
                                height: size.height * 0.05,
                                width: size.width * 0.35,
                                child: Center(
                                  child: Text(
                                    StringConstraint.close,
                                    style: TextStyle(
                                        color: AppColors.appRedColor,
                                        fontFamily: AppFont.latoRegular,
                                        fontSize: size.width * 0.04),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: size.width * 0.03),
                            InkWell(
                              onTap: () {
                                draftRecipeApiCall();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: AppColors.appRedColor,
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(10))),
                                height: size.height * 0.05,
                                width: size.width * 0.35,
                                child: Center(
                                  child: Text(
                                    StringConstraint.saveInDraft,
                                    style: PopUpBottomSheet.popUpButtonText(
                                        size: size, color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )));
        });
  }
}
