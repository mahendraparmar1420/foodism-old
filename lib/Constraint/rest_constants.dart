
class RestConstants {
  /// Base URL
  static const String appURL =
  // "https://staging-api.foodism.xyz/api";
  // "https://beta-api.foodism.xyz/api";
  //     "https://api.foodism.xyz/api";
  "https://stagesocial.foodism.xyz/api/";
  static const appKey = "zbncLuQZqJV8013T3j9k5sRGwtqpclv9gxDOoH01TMdNPWHk6LzgEsQgpo4cX85C";

  static const String version = "v1";
  static const String baseURL = "$appURL/$version";

  ///Auth
  static const String login = "/login";
  static const String otpVerification = "/verification";
  static const String reSendOTP = "/resend-otp";
  static const String signUp = "/signup";
  static const String googleSignIn = "/auth/social-login";
  static const String emailLogin = '/email-login';
  static const String emailSignUp = "/email-signup";
  static const String phoneCountryCode = "/misc/phone-code";
  static const String firebaseLogin = "/firebaselogin";
  static const String firebaseCheck = "/firebasemobilelogin";
  static const String firebaseSignup = "/firebasesignUpVerification";


  ///Recipe
  static const String recipeList = "/recipe";
  static const String detailedRecipe = "/recipe/";
  static const String recipeBookMark = "/bookmarks";
  static const String recipe = "/recipe/";
  static const String iMadeIt = "/recipe/imadeit";
  static const String recipeReaction = "/recipe/reaction";
  static const String addRecipe = "/recipe/create-update";
  static const String servingType = "/serving-type";
  static const String deleteRecipe = "/recipe/";
  static const String recipeCount = "/recipe/view-count";
  static const String recipeSuggestion = "/suggestion/recipe";
  static const String profileSuggestion = "/suggestion/user";
  static const String eventSuggestion = "/suggestion/event";
  static const String treatSuggestion = "/suggestion/treat";

  /// upload Image
  static const String uploadImage = "/upload-request?";

  ///Event
  static const String eventList = "/event/list";
  static const String showEvent = "/event/";
  static const String addParticipant = "/event/add-participant";
  static const String bookmarkAddEvent = "/event/bookmark/add";
  static const String bookmarkRemoveEvent = "/event/bookmark/remove";
  static const String participateList = "/event/";

  ///Filter
  // static const String dietCategory = "/misc/diet-category";
  static const String foodPreferences = "/misc/food-preference";

  static const String cuisinePreferences = "/misc/cuisine-preference";
  static const String dishType = "/dish-type";
  static const String unit = "/unit";
  static const String language = "/misc/languages";

  ///Subscribe
  static const String followers = "/followers";

  ///Block
  static const String block = "/block";
  static const String blockedAccount = "/blockList";

  ///User Report
  static const String reportUser = "/user/report";

  ///Following
  static const String following = "/following";
  static const String follow = "/follow";
  static const String unFollow = "/unfollow";

  ///Profile
  static const String profileData = "/profile/";
  static const String profileFollow = "/following/";
  static const String profileSubscribe = "/followers/";
  static const String profileFilter = "/profile/filters";

  static const String meLatest = "/melatest";
  static const String editProfile = "/me";
  static const String myImage = "/my-image";
  static const String city = "/misc/cities";

  static const String hostEvent = "/event/create";

  static const String changeMobileVerify = "/changeDetails/firebase/mobile";
  static const String mobileNumberUpdated = "/changeDetails/firebase/mobile/verify";

  // static const String changeMobileVerify = "/changeDetails/mobile";
  // static const String mobileNumberUpdated = "/changeDetails/mobile/verify";

  static const String deleteAccountRequest = "/firebase/deleteAccountReq";
  static const String deleteAccountConfirm = "/firebase/deleteAccount";

  static const String mobileNumberVisibility = "/visibility/mobile";
  static const String emailVisibility = "/visibility/email";

  static const String support = "/user/support";

  static const String userFeedBack = "/user-feedback";

  ///Logout
  static const String logOut = "/logout";

  ///FLP
  static const String userBankList = "/user/bank/listing";
  static const String userBankAdd = "/user/bank/add";
  static const String getUserTransaction = "/flp/user/transaction";
  static const String setPrimaryAccount = "/user/bank/";
  static const String getUserBalance = "/flp/user/balance";
  static const String editBank = "/user/bank/";
  static const String redeemPoints = "/flp/user/redemption/request";
  static const String flpUserEligibility = '/flp/user/eligibility';
  static const String userRedeem = "/flp/user/redemption/request";
  static const String redeemPointRequestHistory = "/flp/user/redemption/request/listing";
  static const String foodismPointRedeemedHistory = "/flp/user/redemption/request-accpeted/listing";
  static const String paymentHistory = "/flp/user/redemption/payment/history";
  /// Direct Message
  static const String chattedUserList = "/chat";
  static const String startChat = "/chat/create";
  static const String chatNotification = "/chat/send";
  static const String userList = "/profile/authfilters";
  static const String addLastMsg = "/chat/lastmsg";
  static const String chattedUserDelete = "/chat/user-delete";

  /// treat
  static const String uploadVlog = "/treat/create-update?";
  static const String treatList = "/treat?";
  static const String treatAddBookmark = "/treat/";
  static const String treatCategory = "/misc/treat-category";
  static const String treatViewCount = "/treat/TreatviewCount";
  static const String treatAddReaction = "/treat/reaction";

  ///Notification
  static const String notification = "/notify/";
  static const String readNotification = "/notify/read/update/";

}

class RestHeaders {

  // static Map<String, dynamic> formPostHeaders = {
  //   "Content-Type": "multipart/formdata",
  //   "X-Authorization":
  //       "zbncLuQZqJV8013T3j9k5sRGwtqpclv9gxDOoH01TMdNPWHk6LzgEsQgpo4cX85C",
  //   "Authorization": "Bearer ${getUserToken()}",
  //   "Accept": "*/*"
  // };

  // static Map<String, dynamic> formPostWithHeaders = {
  //   "Content-Type": "multipart/formdata",
  //   "X-Authorization":
  //       "zbncLuQZqJV8013T3j9k5sRGwtqpclv9gxDOoH01TMdNPWHk6LzgEsQgpo4cX85C",
  //   "Authorization": "Bearer ${getUserToken()}",
  //   "Accept": "*/*"
  // };

  static const Map<String, dynamic> formGetWithOutAuthHeaders = {
    "X-Authorization":
    RestConstants.appKey,
    "Accept": "*/*"
  };

  // static Map<String, dynamic> formGetWithAuthHeaders = {
  //   "X-Authorization":
  //       "zbncLuQZqJV8013T3j9k5sRGwtqpclv9gxDOoH01TMdNPWHk6LzgEsQgpo4cX85C",
  //   "Authorization": "Bearer ${getUserToken()}",
  //   "Accept": "*/*"
  // };
}
