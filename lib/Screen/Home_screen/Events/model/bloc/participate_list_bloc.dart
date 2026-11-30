/// File Name : add_participant_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 17-SEPT-2022
/// Purpose : Add Participant bloc
import 'package:foodism/Screen/Home_screen/Events/model/state/add_participant_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/participate_list_ds.dart';
import '../state/participate_list_state.dart';

class ParticipateListBloc extends BaseBloc {
  final _participantListDS = ParticipateListDS();

  final participateListState = PublishSubject<ParticipateListState>();

  void addParticipantDs({required String id}) {
    final result = _participantListDS
        .participateListDS(id: id)
        .map((data) => ParticipateListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ParticipateListState.error(error);
    }).startWith(ParticipateListState.loading());
    result.listen((event) {
      if (event.isError()) {
        participateListState.add(ParticipateListState.error(
          event.error,
          participateListResponse:  event.data,
        ));
      } else {
        participateListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    participateListState.close();

    super.dispose();
  }
}