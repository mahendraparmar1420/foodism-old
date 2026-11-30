/// File Name : add_recipe_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 15-SEPT-2022
/// Purpose : Add Recipe bloc

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Add%20Recipe/model/ds/add_recipe_ds.dart';
import 'package:foodism/Screen/Add%20Recipe/model/state/add_recipe_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../base/base_bloc.dart';

class AddRecipeBloc extends BaseBloc {
  final _addRecipeDS = AddRecipeDS();

  final addRecipeState = PublishSubject<AddRecipeState>();

  void addRecipeDs({required FormData formData}) {
    final result = _addRecipeDS
        .addRecipeDS(formData: formData)
        .map((data) => AddRecipeState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return AddRecipeState.error(error);
    }).startWith(AddRecipeState.loading());
    result.listen((event) {
      if (event.isError()) {
        addRecipeState.add(AddRecipeState.error(
          event.error,
          addRecipeResponse: event.data,
        ));
      } else {
        addRecipeState.add(event);
      }
    });
  }

  @override
  void dispose() {
    addRecipeState.close();

    super.dispose();
  }
}