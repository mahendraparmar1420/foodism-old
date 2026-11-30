/// File Name : upload_treat_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 18-Nov-2022
/// Purpose : Upload treat bloc
import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/upload_vlog_ds.dart';
import '../state/upload_treat_state.dart';

class UploadVlogBloc extends BaseBloc {
  final _uploadVlogDS = UploadVlogDs();

  final uploadVlogState = PublishSubject<UploadTreatState>();

  void uploadVlogDs(
      {String? title,
      String? coverPhoto,
      String? vlogType,
      String? videoURL,
      String? desc,
      String? location,
      String? vlogCategory}) {
    final result = _uploadVlogDS
        .uploadVlogDs(
            title: title,
            coverPhoto: coverPhoto,
            videoDesc: desc,
            vlogCategory: vlogCategory,
            location: location,
            videoURL: videoURL,
            vlogType: vlogType)
        .map((data) => UploadTreatState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UploadTreatState.error(error);
    }).startWith(UploadTreatState.loading());
    result.listen((event) {
      if (event.isError()) {
        uploadVlogState.add(UploadTreatState.error(
          event.error,
          uploadVlogResponse: event.data,
        ));
      } else {
        uploadVlogState.add(event);
      }
    });
  }

  @override
  void dispose() {
    uploadVlogState.close();

    super.dispose();
  }
}
