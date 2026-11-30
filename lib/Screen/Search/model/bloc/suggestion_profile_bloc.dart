/// File Name :suggestion_profile_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 24-Jan-2023
/// Purpose : Profile Suggestion Bloc

import 'package:foodism/Screen/Search/model/entity/recipe_suggestion_request.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/suggestion_profile_ds.dart';
import '../state/suggestion_profile_state.dart';

class ProfileSuggestionBloc extends BaseBloc {
  final _profileFilterDs = ProfileSuggestionDS();

  final profileState = PublishSubject<ProfileSuggestionState>();

  void profileSuggestionDs({required SuggestionRequest suggestionRequest}) {
    final result = _profileFilterDs
        .profileSuggestionDS(recipeSuggestionRequest: suggestionRequest)
        .map((data) => ProfileSuggestionState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ProfileSuggestionState.error(error);
    }).startWith(ProfileSuggestionState.loading());
    result.listen((event) {
      if (event.isError()) {
        profileState.add(ProfileSuggestionState.error(
          event.error,
          suggestionRecipeListModel:  event.data,
        ));
      } else {
        profileState.add(event);
      }
    });
  }

  @override
  void dispose() {
    profileState.close();
    super.dispose();
  }
}
