/// File Name : feed_back_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 04-OCT-2022
/// Purpose : Feed Back bloc

import 'package:foodism/Screen/Burger%20Menu/Model/entity/feed_back_request.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../base/base_bloc.dart';
import '../ds/feed_back_ds.dart';
import '../state/feed_back_state.dart';

class FeedBackBloc extends BaseBloc {
  final _feedBackDS = FeedBackDS();

  final feedBackState = PublishSubject<FeedBackState>();

  void feedBackDs({required FeedBackRequest feedBackRequest}) {
    final result = _feedBackDS
        .feedBackDS(feedBackRequest: feedBackRequest)
        .map((data) => FeedBackState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return FeedBackState.error(error);
    }).startWith(FeedBackState.loading());
    result.listen((event) {
      if (event.isError()) {
        feedBackState.add(FeedBackState.error(
          event.error,
          feedBackResponse: event.data,
        ));
      } else {
        feedBackState.add(event);
      }
    });
  }

  @override
  void dispose() {
    feedBackState.close();

    super.dispose();
  }
}