import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Constraint/shared_preferences_constraint.dart';
import 'package:foodism/Screen/City/entity/city_response.dart';
import 'package:foodism/Screen/Followers%20Screen/model/entity/followers_response.dart';
import 'package:foodism/Screen/Following%20Page/model/entity/following_response.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/cuisine_preference_response.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/language_response.dart';
import 'package:foodism/main.dart';

import '../Screen/Home_screen/Events/model/entity/modeFilterValue.dart';
import '../Screen/Home_screen/Filter/model/entity/diet_category_response.dart';
import '../Screen/Home_screen/Filter/model/entity/dish_type_response.dart';
import '../Screen/Home_screen/Filter/model/entity/unit_response.dart';
import '../Screen/Home_screen/Recipes/model/entity/recipe_bookmark.dart';
import '../Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';
import '../Screen/Home_screen/Recipes/model/entity/serving_type_response.dart';
import '../Screen/Home_screen/Treats/model/entity/treat_category_entity.dart';

class StringConstraint {
  static String appName = 'Foodism';

  /// Home Screen
  static const String recipes = "Recipes";
  static const String events = "Events";
  static const String profiles = "Profiles";
  static const String profile = "Profile";
  static const String all = "All";
  static const String filter = "Filter";
  static const String register = "Register";
  static const String registrationForm = "Registration Form";
  static const String foodism = "Foodism";
  static const String allRecipes = "All Recipes";
  static const String videoRecipes = "Video Recipes";
  static const String unblock = "Unblock";

  ///Login Screen
  static const String skip = "Skip";
  static const String welcome = "Join the food community now,";
  static const String homeOf = "Home of the";
  static const String theFood = "food industry";
  static const String industry = "industry";
  static const String ifItsFoodItsFoodism = "If it's food, it's foodism";
  static const String signIn = "Sign In";
  static const String otp = "OTP";
  static const String submitSmall = "Submit";
  static const String dontHaveAnAccount = "Don't have an account? ";
  static const String orContinueWith = "  Or continue with  ";
  static const String signUp = "Sign Up";
  static const String byClicking =
      "By clicking the above button, you agree to our";

  static const String termsOfService = " Terms of Service ";
  static const String and = "and ";
  static const String privacyPolicy = "Privacy Policy";
  static const String signInForBestFoodExp =
      "Sign in to foodism\nfor best food\nexperience";

  /// Home Screen
  static const String upcomingEvents = "Upcoming Events";
  static const String ongoingEvents = "Ongoing Events";

  static const String recipesFilter = "Recipe Filter";
  static const String eventFilter = "Event Filter";
  static const String treatsFilter = "Treats Filter";

  /// Burger Menu
  static const String comingSoon = "Coming Soon";
  static const String marketOpeningSoon = "Magazine coming soon";
  static const String clickHere = "Click here";
  static const String feedBackForm = "Feedback Form";
  static const String feedBackText1 =
      "Hi! We need five minutes of your time... Please fill-in this form to enable us to know you better in order to collaborate more effectively. Thank you!";
  static const String feedBackSuccessText = "Thank you so much ";
  static const String feedBackSuccessText2 = "for sharing your valuable time!";
  static const String feedBackSuccessText3 = "We'll stay connected!";
  static const String preview = "Preview";
  static const String uploadVideo = "Upload Treats";
  static const String shortDesc = "Short Description";
  static const String videoCategories = "Video Category";

  ///SignUp Screen
  static const String signUpWith = "Sign Up With";
  static const String or = "OR";
  static const String name = "Name";
  static const String mobile = "Mobile";
  static const String mobileNumber = "Mobile Number";
  static const String email = "Email";
  static const String password = "Password";
  static const String login = "Login";
  static const String loginNew = "Log In";
  static const String referralCode = "Referral Code";
  static const String sendOtp = "SEND OTP";
  static const String sendOtpSmall = "Send OTP";
  static const String iAccept = "I accept ";
  static const String iAgree = "I agree to";
  static const String loginWithEmail = "Login With Email?";
  static const String apply = "Apply";
  static const String save = "Save";
  static const String signInOrSignUp = "Sign In or Sign Up";
  static const String alert = "Alert!!!";
  static const String confirmRegistration = "Confirm Registration";
  static const String youMustSignInToViewMore =
      "Oh, Hey! You must sign in to perform this action.";

  // static const String termsAcceptAlert = "for Continue, must agree Foodism Terms of Service and Privacy Policy.";
  static const String termsAcceptAlert =
      "Please accept our Terms of Service and Privacy Policy.";
  static const String confirmRegistrationContent =
      "You will have to confirm your registration to be a part of this event.";
  static const String confirmDeleteRecipeContent =
      "Are you sure you want to delete this recipe?";
  static const String cancel = "Cancel";
  static const String closeMsg = "Do you want to exit from Foodism?";
  static const String exit = "Exit";

  /// Profile Screen
  static const String viewMore = "View More";
  static const String noRecipeAvailable = "No Recipe Available";
  static const String noEventAvailable = "No Event Available";
  static const String noProfileAvailable = "No Profile Available";
  static const String loginWithMobile = "Login With Mobile?";
  static const String loginWith = "Login With";
  static const String otpSentTo = "OTP has been sent on ";
  static const String notYoursEdit = "Not Yours? Edit";
  static const String resendOtp = "RESEND OTP";
  static const String resendOtpSmall = "Resend OTP";
  static const String submit = "Submit";
  static const String submitC = "Submit";
  static const String somethingWrong = "Something Wrong";
  static const String okay = "Okay";

  ///Recipe View
  static const String dietCategory = "Diet Category";
  static const String portionQuantity = "Portion/Quantity";
  static const String recipePreparationTime =
      "Recipe Preparation Time - Total Time";
  static const String mins = "mins";
  static const String min = "min";
  static const String addBrands = "Add Brands";
  static const String brands = "Brands";

  static const String preparation = "Preparation";
  static const String cooking = "Cooking";
  static const String baking = "Baking";
  static const String ingredients = "Ingredients";
  static const String utensils = "Utensils";
  static const String dishType = "Dish type";
  static const String cuisineType = "Cuisine type";
  static const String steps = "Steps";
  static const String finalNote = "Final Note";
  static const String iMadeIt = "I Made It";

  static const String userOption = "User Option";
  static const String visitProfile = "Visit Profile";
  static const String blockUser = "Block User";
  static const String reportUser = "Report User";
  static const String reportContent = "Report Content";

  static const String host = "Host";
  static const String interested = "Interested";

  ///Drafts
  static const String drafts = "Drafts";

  ///Edit Profile
  static const String editProfile = "Edit Profile";
  static const String enterYourName = "Enter Your Name";
  static const String foodismHandle = "Foodism Handle";
  static const String enterYourHandleName = "Enter Your Handle Name";
  static const String about = "About";
  static const String tellUsSomethingAboutYou = "Tell us something about you";
  static const String gender = "Gender";
  static const String male = "Male";
  static const String female = "Female";
  static const String preferNotToSay = "Prefer not to say";
  static const String dateOfBirth = "Date of Birth";
  static const String city = "City";
  static const String preferredLanguage = "Preferred Language";
  static const String language = "Language";
  static const String done = "Done";
  static const String dietPreference = "Diet Preference";
  static const String cuisinePreference = "Cuisine Preference";
  static const String uploadProfilePhotos = "Upload Profile Photos";
  static const String enterFullName = "Enter Full Name";
  static const String enterName = "Enter Name";
  static const String enterVlogTitle = "Enter Treat Title";
  static const String enterVlogDesc = "Enter Treat Description";
  static const String que1Validation = "Please tick the applicable";
  static const String que2Validation =
      "Please Select Any Associate Food Industry";
  static const String que3Validation =
      "Please Select Any One Collaborate With Us";
  static const String socialMediaPresenceValidation =
      "Please Select Any Social Media Presence";

  ///Support
  static const String support = "Support";
  static const String writeToUs = "Write to us";
  static const String subject = "Subject";
  static const String description = "Description";
  static const String uploadScreenShot = "Upload Screenshot";
  static const String phoneNumber = "Phone Number";
  static const String emailAddress = "Email Address";
  static const String enterSubject = "Enter Subject";
  static const String enterDescription = "Enter Description";
  static const String location = "Location";
  static const String nameOfOrg = "Name  of Organisation/Venture";
  static const String birthDate = "Birth Date";
  static const String socialMediaPresence = "Social Media Presence";
  static const String que1 = "Are you a...";
  static const String queSmall1 = "(Please tick all that are applicable)";
  static const String que2 =
      "Since when are you associated with the Food Industry?";
  static const String que3 = "Would you like to collaborate with us?";
  static const String queSmall3 = "(please pick any one)";
  static const String que4 = "On what areas can we collaborate with you?";
  static const String que5 = "Would you like to receive updates from Foodism?";
  static const String que6 = "Anything else that you wish to add?";

  static const String termsCondition = "Terms & Conditions";
  static const String cookiePolicy = "Cookie Policy";
  static const String communityGuidelines = "Community Guidelines";
  static const String policies = "Policies";
  static const String following = "Following";

  static const String follow = "Follow";

  static const String subscribers = "Followers";
  static const String subscriber = "Follower";
  static const String blockedAccounts = "Blocked Accounts";

  static const String privacyPolicyUrl = "https://foodism.xyz/privacy-policy/#two";

  // static const String privacyPolicyUrl = "https://privacy.foodism.xyz/policies/privacy";
  // static const String privacyPolicyUrl = "https://staging.d1y3par5ky7iqw.amplifyapp.com/web/help-center";
  static const String termsConditionUrl = "https://foodism.xyz/privacy-policy/#three";

  // static const String termsConditionUrl = "https://foodism.xyz/terms";
  static const String cookiePolicyUrl = "https://foodism.xyz/privacy-policy/#five";

  // static const String cookiePolicyUrl = "https://foodism.xyz/cookie";
  static const String communityGuidelinesUrl = "https://foodism.xyz/privacy-policy/#one";

  // static const String communityGuidelinesUrl = "https://foodism.xyz/community-guidelines";

  ///Settings
  static const String privacy = "Privacy";
  static const String deleteAccount = "Delete Account";
  static const String changeDetails = "Change Details";
  static const String notification = "Notification";
  static const String settings = "Settings";
  static const String changeMobileNumber = "Change Mobile No";
  static const String phoneNumberNotUpdated =
      "Kindly Update Your Mobile Number";
  static const String changeEmailId = "Change Email Id";
  static const String enterNewMobileNumber = "Enter New Mobile Number";
  static const String verifyMobileBigText =
      "Verify mobile number to permanently change your account mobile number";
  static const String enterNewEmailId = "Enter New Email Id";
  static const String enterEmailAddress = "Enter Valid Email Address";
  static const String verifyEmailBigText =
      "Verify email id to permanently change your account's email id";
  static const String phoneNumberVisibility = "Phone Number Visibility";
  static const String emailAddressVisibility = "Email Address Visibility";
  static const String pleaseEnterEmail = "Please Enter Your Email";
  static const String pleaseEnterMobile = "Please enter your number first";
  static const String pleaseEnterDigit = "Please enter 10 digit valid number";
  static const String pleaseEnterPassword = "please Enter The Password";

  static const String enterMobileNumber = "Enter mobile number";
  static const String verifyMobileForDeleteBigText =
      "Verify mobile number to permanently delete your account";
  static const String enterYourVerificationCode =
      "Enter your verification code";
  static const String verifyMobileNumber = "Verify mobile number";

  ///My Favourites
  static const String myFavourites = "My Favourites";
  static const String haventAddedEvent = "You haven't added any Event";

  static const String unfollow = "Unfollow";

  static const String profileDetails = "Profile Details";

  ///Recipe
  static const String addRecipe = "Add Recipe";
  static const String updateRecipe = "Update Recipe";
  static const String addCoverPhoto = "Add Cover Photo";
  static const String addStepPhoto = "Add Step Photo";
  static const String recipeCard = "Recipe Card";
  static const String recipeDescription = "Recipe Description";
  static const String resting = "Resting";
  static const String brandsForRecipe = "Brands for recipe";
  static const String addIngredientsBrand = "Add Ingredient's Brand";
  static const String addMoreBrand = "Add More Brand";
  static const String addMoreIngredients = "Add More Ingredients";
  static const String addMoreUtensils = "Add More Utensils";
  static const String addMoreSteps = "Add More Step";
  static const String addFullVideo = "Add Full Video";
  static const String addFullVideoDescription = "Add Full Video Description";
  static const String recipeCountAdded = " Viewed this Recipe";
  static const String addRecipeStep = "Please Enter a Valid Step";
  static const String close = "Close";
  static const String enterTheStepsInDetail = "Enter The Steps in Detail";
  static const String recipeNameValidator = "Please Enter Recipe Name";
  static const String addRecipeImage = "Please Select The Cover Photo";
  static const String recipeDesc = "Please Enter Recipe Description";
  static const String dietCategoryValidator = "Please Select Diet Category";
  static const String portionQtyValidator =
      "Please Select The Portion Quantity";
  static const String preparationTimeValidator =
      "Please Enter The Preparation Time";
  static const String cookingTimeValidator = "Please Enter The Cooking Time";
  static const String bakingTimeValidator = "Please Enter The Baking Time";
  static const String ingredientsQtyValidator =
      "Please Enter the Qty in All the Field";
  static const String restingTimeValidator = "Please Enter The Resting Time";
  static const String ingredientsValidator = "Enter 3 Ingredients";
  static const String utensilsValidator = "Please Enter The Utensils";
  static const String dishTypeValidator = "Please Select Dish Type";
  static const String cuisineTypeValidator = "Please Select Cuisine Type";
  static const String brandForRecipe = "Please Enter The Recipe Brand";
  static const String finalNoteValidator = "Please Enter The Final Note";
  static const String recipeStepEmpty = "Recipe Step Can not accept empty";
  static const String addaIngredientsValue = "Add a Ingredients Value";

  ///Events
  static const String eventDate = "Event Date";
  static const String eventTime = "Event Time";
  static const String eventLanguage = "Event Language";
  static const String eventAddress = "Event Address";
  static const String eventLink = "Event Link";
  static const String aboutHost = "About Host";
  static const String hostTermsCondition = "Host Terms & Conditions";
  static const String imageOrVideo =
      "Upload full video of your recipe using upload video recipes";
  static const String ifImage = "If you have a written recipe, add steps";
  static const String saveRecipeDraft = "Save Recipe in Draft";
  static const String saveRecipeText =
      ", few ingredients have quantity missing. Please add the units and quantities to submit your new recipe.";
  static const String saveInDraft = "Save In Draft";
  static const String participateList = "Participant List";

  ///Host Events
  static const String hostEvents = "Host Event";
  static const String nameOfEvent = "Name of the Event";
  static const String addMoreImage = "ADD MORE IMAGES";
  static const String eventType = "Event Type";
  static const String next = "Next";
  static const String onlineEvents = "Online";
  static const String offlineEvents = "Offline";
  static const String addEventAddress = "Add Event Address";
  static const String addOnlineEventLink = "Add Online Event Link";
  static const String chooseFrom = "Choose From";
  static const String gallery = "Gallery";
  static const String camera = "Camera";
  static const String file = "File";
  static const String startDate = "Start Date";
  static const String startTime = "Start Time";
  static const String endDate = "End Date";
  static const String endTime = "End Time";
  static const String termsAndCondition = "Terms & Condition";

  static const String pleaseEnterAName = "Please Enter a Name";
  static const String pleaseEnterAEventType = "Please Enter A Event Type";
  static const String pleaseEnterADescription = "Please Enter A Description";
  static const String pleaseChooseStartDate = "Please Choose Start Date";
  static const String pleaseChooseStartTime = "Please Choose Start Time";
  static const String pleaseChooseEndDate = "Please Choose End Date";
  static const String pleaseChooseEndTime = "Please Choose End Time";
  static const String pleaseChooseEventLanguage =
      "Please Choose Event Language";
  static const String pleaseEnterAAboutHost = "Please Enter A About Host";
  static const String pleaseEnterATAndC = "Please Enter A Terms & Condition";
  static const String pleaseAddCoverPhoto = "Please Add Cover Photo";
  static const String pleaseEnterAOnlineLink = "Please Enter a Online Link";
  static const String pleaseEnterAOfflineAddress =
      "Please Enter a Offline Address";
  static const String pleaseChooseYourCity = "Please Choose Your city";
  static const String pleaseEnterUniqueName =
      "Please Enter a Unique Event Name";

  ///Share this recipe
  static const String shareThisRecipe = "Share this recipe";
  static const String shareTheLinkWith = "Share the link via";
  static const String recipeLink = "Recipe link";
  static const String deleteRecipe = "Delete Recipe";

  /// Exception
  static String serverError =
      'Couldn\'t connect with server. Please try again.';
  static const String invalidOTP = "Invalid OTP";
  static const String enterValidOTP = "Enter Valid OTP";
  static const String noDataFound = "No Data Found";

  static String somethingWrong2 = 'Something went wrong, please try again!';
  static String somethingWrong3 =
      'Something went wrong, please Delete and try again!';

  static String errorStatusCodeText =
      "  static String errorStatusCodeText  = Error Occurred while Communication with Server with StatusCode";
  static String communicationError = "Error During Communication";
  static String invalidRequestText = "Invalid Request";
  static String unAuthorisedText = "Unauthorised";
  static String invalidInput = "Invalid Input";

  ///Treat
  static String treats = "Treats";
  static String treatLink = "Treats Link";
  static String treatUpload = "Treats upload Successfully!!!";
  static String treatDescription = "Treats Description";
  static String treatCategory = "Category";
  static String treatLocation = "Location";

  /// Recipe Validation
  static const selectDietCategory = "Select Diet Category";
  static const selectPortionId = "Select Portion Quantity";
  static const selectPreparationTime = "Select Preparation Time";
  static const selectCookingTime = "Add Cooking Time";
  static const selectBakingTime = "Add Baking Time";
  static const selectRestingTime = "Add Resting Time";
  static const selectDishTypeId = "Add Dish Type";
  static const selectCuisineTypeId = "Add CuisineType";
  static const selectBrandsForRecipe = "Please Enter a Valid Brands For Recipe";
  static const selectUtensils = "Please Enter a Valid Utensils";
  static const selectFinalNote = "Please Enter The Final Note";
  static const selectVideo = "Please Select a Video";
  static const imageNotSelected = "Image Not Selected!!";
  static const fileNotSelected = "File Not Selected!!";
  static const imageBigger = "Image Bigger Than 5mb";
  static const selectVideoCategory = "Please Select Video Category";
  static const selectVideoDescription = "Please Enter Video Description";
  static const selectStepDetail = "Please Enter Recipe Step Detail";
  static const selectStepPhoto = "Please Select a Step Photo";
  static const selectCoverPhoto = "Please Select CoverPhoto";
  static const notFollowingYet = "You have not Following anyone!!!";
  static const notSubscribeYet = "Not Anyone Followed you!!!";
  static const waitSometime = "While Uploading Process can't delete!!!";
  static const waitSomeTime2 = "Another Uploading in Process!!!";
  static const uploadInProgress = "  Upload in Progress...";
  static const brandNameValidation = "Please Enter Brand Name";
  static const brandNameMultiValidation =
      "Please Enter Brand Name or Remove It";
  static const videoBigger = "Video Bigger Than 20mb";
  static const imagePreview = "Image Preview";
  static const pdfPreview = "PDF Preview";
  static const videoPreview = "Video Preview";

  /// chat module
  static String selectContact = "Select Contact";
  static String clearChat = "Clear This chat?";
  static String areYouSureYouWantToClearChat =
      "Are you sure you want to clear chat!";
  static String clearChatButton = "Clear Chat";
  static String cancelButton = "Cancel";
  static String chatEmpty =
      "To start messaging, tap 💬 at the bottom of your screen.";
  static String fileSaved = "ile Saved.";
  static String deleteThisChat = "Delete this chat?";
  static String deleteChatButton = "Delete Chat";
  static String areYouSureDeleteMessage =
      "Are you sure you want to delete this chat?";

  static const String s3ImageURL =
      // "https://d1txu74sc2a6pv.cloudfront.net";
      // "https://d2bpuxi4d4haow.cloudfront.net";
      // "https://d2zflmatg2m6uq.cloudfront.net";
      "https://d3s43g258b91qc.cloudfront.net";
  static const String s3ProfileURL =
      // "https://d1txu74sc2a6pv.cloudfront.net";
      // "https://d2bpuxi4d4haow.cloudfront.net";
      // "https://d2zflmatg2m6uq.cloudfront.net";
      "https://d3s43g258b91qc.cloudfront.net";
  static const String s3ProfileRecipe =
      // "https://d1txu74sc2a6pv.cloudfront.net";
      // "https://d2bpuxi4d4haow.cloudfront.net";
      // "https://d2zflmatg2m6uq.cloudfront.net";
      "https://d3s43g258b91qc.cloudfront.net";
  static const String s3PrefixVideoURL = "https://vod.foodism.xyz/hls/";

  // static const String sharePreFixURL = "https://app.foodism.xyz";
  static const String sharePreFixURL = "https://stage.foodism.xyz";

  // static const String sharePreFixURL = "https://stage.foodism.xyz";

  // static const String sharePreFixURL = "https://beta.foodism.xyz";

  ///No data found
  static const String oopsNoDataFound = "Oops! No Data found";
  static const String noBlockedUsers = "No blocked users found";
  static const String noNotificationsFound = "No notifications found";
  static const String noSubscriber = "Not Anyone Followed";
  static const String noFollowing = "You have not Following anyone";

  ///Refer & Earn
  static const String refer = "Refer a friend";
  static const String referHeading1 = "50 Foodism Points";
  static const String referHeading2 = "at Referral Sign up";
  static const String earnPoints = "Earn 50 Points";
  static const String howItWorks = "How it works?";
  static const String shareYourCode = "Share Your Code";
  static const String successfulReferral = "Successful referall sign up";
  static const String youAndYourFriend =
      "You and your friend earn 50 points each";
  static const String referNow = "Refer Now";

  ///FLP
  static const String eligibility = "Eligibility";
  static const String userUploadsMin3Recipes = "User uploads min 3 recipes";
  static const String reactions = "Reactions";
  static const String youAreEligible = "You Are Eligible";
  static const String gathers50UniqueViews = "Gathers 50 unique views";
  static const String uniqueViews = "Unique Views";
  static const String acquires30Reactions =
      "Acquires 30 reactions on all recipes";
  static const String enterRedeemPoints = "Enter Redeem Points";
  static const String note = "Note";
  static const String pleaseEnterRedeemPoint = "Please Enter Redeem Points";
  static const String date = "Date";
  static const String remarks = "Remarks";
  static const String points = "Points";
  static const String amount = "Amount";
  static String notShouldToRefer =
      "User should not be able to points unless reached ${SharedPref.localStorage.getString(SharedPrefConstraint.minBalance)}";
  static const String flpIntro = "FLP Introduction";

  ///Add Bank
  static const String addBank = "Add Bank";
  static const String enterAccountHolderName = "Enter account holder name";
  static const String enterBankName = "Enter your bank name";
  static const String enterAccountNumber = "Enter account number";
  static const String enterIfscCode = "Enter IFSC Code";
  static const String enterBranchName = "Enter bank branch name";
  static const String enterBranchCode = "Enter bank branch code";
  static const String primary = "Primary";
  static const String secondary = "Secondary";
  static const String add = "Add";
  static const String editBank = "Edit Bank";
  static const String update = "Update";
  static const String enterUpi = "Enter UPI Id";

  ///Bank View
  static const String bankDetails = "Bank Details";
  static const String bankName = "Bank Name";
  static const String accountHolderName = "Account Holder Name";
  static const String accountNumber = "Account Number";
  static const String ifscCode = "IFSC Code";
  static const String branchName = "Branch Name";
  static const String branchCode = "Branch Code";
  static const String accountType = "Account Type";
  static const String accountInformation = "Account Information";
  static const String upiID = "UPI ID";

  ///FLP
  static const String transaction = "Transactions History";
  static const String bankList = "Manage Bank";
  static const String withdrawFoodismPoint = "Withdraw Foodism Point";
  static const String withdrawRequestHistory = "Withdraw Request History";
  static const String foodismPointRedeemedHistory = "FLP Redeemed History";
  static const String paymentHistory = "Payment History";
  static const String transactionHistory = "Transaction History";
  static const String flp = "FLP";

  ///Add Bank Validation
  static const String holderNameException = "Enter Account Holder Name";
  static const String bankNameException = "Enter Bank Name";
  static const String accountNumberException = "Enter Account Holder Number";
  static const String ifscCodeException = "Enter IFSC Code";
  static const String branchNameException = "Enter Bank Branch Name";
  static const String upiIdValidation = "Enter a Valid UPI Id";

  ///User Redeem
  static const String redeem = "Redeem";
  static const String redeemPoints = "Redeem Points";
  static const String anAmountOfPointsYouWantToRedeem = "Enter redeem points";
  static const String enterRemark = "Enter remark";
  static const String totalRewardsEarned = "Total FLP Points";
  static const String totalEarned = "Total Earned";
  static const String redeemPointsException = "Enter redeem points first";
  static const String remarkException = "Enter remark first";
  static const String pointsNotAvailableException =
      "Points that you entered are more than available points";

  /// Refresh Indicator
  static const String pullToLoad = "pull up load";
  static const String loadRetry = "Load Failed!Click retry!";
  static const String releaseToLoad = "release to load more";
  static const String noMoreData = "No more Data";

  ///Popup Bottom Sheet
  static const String profileSubmitSuccess = "Profile Updated Successfully";
  static const String eventSubmitSuccess = "Event Submitted Successfully";
  static const String registrationSuccessfully = "Registration Successful";
  static const String mobileNumberUpdatedSuccessfully =
      "Mobile Number Updated Successfully";
  static const String letsKetchupSoon = "Let's Ketchup Soon";
  static const String noDetailsAvailable = "No Details Available";
  static const String supportText =
      "Your support has been escalated. We apologize for the inconvenience. Thank you for your valuable feedback.";

  ///Treat Emoji
  static const oneThousand = "oneThousand";
  static const amazed = "amazed";
  static const loveColor = "loveColor";
  static const loveLine = "loveLine";
  static const meh = "meh";
  static const rock = "rock";

  ///WalkThrough
  static const plusWalkText = "Tap here for adding recipes";
  static const recipeWalkText = "Find recipes and recipe videos here";
  static const eventWalkText = "Check upcoming and ongoing events here";
  static const treatsWalkText = "Explore more video content";
  static const recipeFilterWalkText = "Use filter for advanced search";
  static const notificationWalkText = "View all notifications here";
  static const dmWalkText = "Send private photos, files or messages";
  static const threeDotWalkText = "Click here for more user options";
  static const drawerWalkText = "Expand shortcuts for more user options";
  static const draftRecipeWalkText = "Find your draft recipes here";
  static const myFavouritesWalkText = "Collection of your bookmarked recipes";
  static const fLPWalkText = "Know more about the Foodism Loyalty Program";
  static const referEarnWalkText = "Locate your unique referral code ";
  static const searchWalkText = "Search through your profile";
  static const pointsWalkText = "Click here to view point history";

  static int totalRecipe = 0;
}

class StringListConstraint {
  static const List<String> recipeMainFilterList = [
    "Diet Category",
    "Cuisine Type",
    "Cooking Time",
    "Ingredients Used",
    "Dish Type",
    "Sort"
  ];

  static const List<String> eventMainFilterList = [
    "Mode",
    "Date-Range",
    "Sort"
  ];

  static const List<String> treatsMainFilterList = [
    "Category",
  ];

  static const List<String> videoCategories = [
    "Travel",
    "Health and Wellness",
    "Reviews",
    "Children",
    "Tips and Tricks",
    "Machinery/Processing equipment",
    "Kitchen garden/Hydroponics",
    "Skills",
    "Knowledge Series"
  ];

  static const List<String> profilesFilterList = ["Filter", "City"];

  static List<DietCategoryList> dietCategory = [];
  static List<CuisinesPreferenceList> cuisinesType = [];
  static List<DishSortList> dishType = [];
  static List<UnitList> unitListType = [];
  static List<FollowingList> followingList = [];
  static List<SubscribeList> subscribeList = [];
  static List<RecipeBookMarks> recipeBookMarkList = [];
  static List<EventsBookMarks> eventBookMarkList = [];
  static List<TreatsBookMarks> treatBookMarkList = [];
  static List<CityData> cityData = [];
  static List<LanguageData> languageData = [];
  static List<ServingTypeList> servingTypeList = [];
  static List<TreatCategoryList> treatCategoryList = [];

  static clearData() {
    recipeBookMarkList = [];
    eventBookMarkList = [];
    followingList = [];
    subscribeList = [];
    SharedPref.localStorage.clear();
    SharedPref.localStorage.remove(SharedPrefConstraint.token);
  }

  // static List<RecipeList>

  static const List<String> cookingTime = [
    "Less than 30 Minutes",
    "30 Minutes to 60 Minutes",
    "60 Minutes +"
  ];

  static const List<String> ingredientsUsed = [
    "Less than 5 ingredients",
    "5 to 7 ingredients",
    "More than 7 ingredients"
  ];

  static const List<String> sortRecipe = ["Popular", "Oldest", "Latest"];

  static List<ModeFilterValue> modeFilter = [
    ModeFilterValue(name: "Online", value: "online"),
    ModeFilterValue(name: "Offline", value: "offline")
  ];

  static const List<String> allFilterValues = ["Recipes", "Profiles"];

  static const List<String> filterProfileValues = [
    "Mutual Follow/Following",
    "Similar Cuisine",
    "Similar Diet"
  ];

  static const List<String> sortEventFilter = ["Latest First", "Oldest First"];

  static const List<String> drawerListIcon = [
    ImageConstraint.editProfile,
    ImageConstraint.draft,
    ImageConstraint.bookmark,
    ImageConstraint.policies,
    ImageConstraint.settings,
    ImageConstraint.support,
    ImageConstraint.flp,
    ImageConstraint.referEarnDrawer,
    ImageConstraint.logout,
  ];

  static const List<String> drawerListName = [
    "Edit Profile",
    "Drafts",
    "My Favorites",
    "Policies",
    "Settings",
    "Support",
    "FLP",
    "Refer & Earn",
    "Logout",
  ];

  static const List<String> blockUserList = [
    "Unfollow User",
    "Block All Content",
    "Offensive To Me"
  ];

  static const List<String> reportUserList = [
    "Spam",
    "Not Related To Foodism",
    "False Symbols",
    "Harassment",
    "Plagiarized",
    "Other"
  ];
  static const iconList = <IconData>[
    Icons.home,
    Icons.search,
    CupertinoIcons.book,
    Icons.account_circle,
  ];

  static List<UnitList> unitList = [];

  static List<String> emojiList = [
    "Love-Like",
    "Yummy",
    "Chef",
    "Drool",
    "Spicy"
  ];

  static List<RecipeList> recipeListMain = [];
}

extension StringCasingExtension on String {
  String toCapitalized() =>
      length > 0 ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}' : '';

  String toTitleCase() => replaceAll(RegExp(' +'), ' ')
      .split(' ')
      .map((str) => str.toCapitalized())
      .join(' ');
}

// String capitalizeAllSentence(String value) {
//   var result = value[0].toUpperCase();
//   bool cap = true;
//   for (int i = 1; i < value.length; i++) {
//     if (value[i - 1] == " " && cap == true) {
//       result = result + value[i].toUpperCase();
//     }
//
//     else if(value[i] == "."){
//         cap = true;
//       }
//
//     else {
//       result = result + value[i];
//       cap = false;
//     }
//   }
//   return result;
// }

String capitalizeAllSentence(String value) {
  var result = value[0].toUpperCase();
  bool caps = false;
  bool start = true;

  for (int i = 1; i < value.length; i++) {
    // print("p1");
    if (start == true) {
      // print("p2");

      if (value[i] == " ") {
        // print("p3");

        result = result + value[i].toUpperCase();
        start = false;
      } else if (value[i - 1] == " " && value[i] != " ") {
        result = result + value[i].toUpperCase();
        start = false;
      } else {
        // print("p4");

        result = result + value[i];
      }
    } else {
      // print("p5");

      if (value[i - 1] == " " && caps == true) {
        // print("p6");

        result = result + value[i].toUpperCase();
        caps = false;
      } else {
        // print("p7");

        if (caps && value[i] != " ") {
          // print("p8");

          result = result + value[i].toUpperCase();
          caps = false;
        } else {
          // print("p9");

          result = result + value[i];
        }
      }

      if (value[i] == ".") {
        // print("p10");

        caps = true;
      }
    }
  }
  return result;
}
