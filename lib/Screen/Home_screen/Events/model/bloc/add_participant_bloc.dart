/// File Name : add_participant_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 17-SEPT-2022
/// Purpose : Add Participant bloc
import 'package:foodism/Screen/Home_screen/Events/model/ds/add_participant_ds.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/add_participant_request.dart';
import 'package:foodism/Screen/Home_screen/Events/model/state/add_participant_state.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';

class AddParticipantBloc extends BaseBloc {
  final _addParticipantDS = AddParticipantDS();

  final addParticipant = PublishSubject<AddParticipantState>();

  void addParticipantDs({required AddParticipantRequest participantRequest}) {
    final result = _addParticipantDS
        .addParticipantDS(participantRequest:participantRequest)
        .map((data) => AddParticipantState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return AddParticipantState.error(error);
    }).startWith(AddParticipantState.loading());
    result.listen((event) {
      if (event.isError()) {
        addParticipant.add(AddParticipantState.error(
          event.error,
          participantResponse: event.data,
        ));
      } else {
        addParticipant.add(event);
      }
    });
  }

  @override
  void dispose() {
    addParticipant.close();

    super.dispose();
  }
}