/// File Name :profile_filter_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 15-September-2022
/// Purpose : Login With Phone
import 'package:foodism/Screen/Home_screen/Recipes/model/ds/recipe_list_ds.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/state/recipe_list_state.dart';
import 'package:foodism/Screen/Search/model/entity/profile_filter_request.dart';
import 'package:foodism/Screen/Search/model/state/profile_filter_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/profile_filter_ds.dart';

class ProfileFilterBloc extends BaseBloc {
  final _profileFilterDs = ProfileFilterDS();

  final profileState = PublishSubject<ProfileFilterState>();

  void profileFilterDs({required ProfileFilterRequest profileFilterRequest}) {
    final result = _profileFilterDs
        .profileFilterDS(profileFilterRequest:  profileFilterRequest)
        .map((data) => ProfileFilterState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ProfileFilterState.error(error);
    }).startWith(ProfileFilterState.loading());
    result.listen((event) {
      if (event.isError()) {
        profileState.add(ProfileFilterState.error(
          event.error,
          profileFilterResponse:  event.data,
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
