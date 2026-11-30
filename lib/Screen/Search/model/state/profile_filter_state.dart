/// File Name :profile_filter_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 15-September-2022
/// Purpose : Profile Filter Search
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_reaction_response.dart';

import '../../../../../base/base_ui_state.dart';
import '../entity/profile_filter_response.dart';


class ProfileFilterState extends BaseUiState<ProfileFilterResponse> {
  ProfileFilterResponse? profileFilterResponse;

  ProfileFilterState();

  /// Loading state
  ProfileFilterState.loading() : super.loading();

  /// Completed state
  ProfileFilterState.completed(ProfileFilterResponse profileFilterResponse) : super.completed(data: profileFilterResponse);

  /// Error state
  ProfileFilterState.error(
      dynamic exception, {
        this.profileFilterResponse,
      }) : super.error(exception);
}
