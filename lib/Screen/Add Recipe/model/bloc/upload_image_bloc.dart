/// File Name : upload_image_bloc.dart
/// Created by: Hardik Dangar
/// Created Date : 15-SEPT-2022
/// Purpose : Upload Image bloc

import 'package:rxdart/rxdart.dart';
import '../../../../base/base_bloc.dart';
import '../ds/upload_image_ds.dart';
import '../state/upload_image_state.dart';

class UploadImageBloc extends BaseBloc {
  final _uploadImageDS = UploadImageDs();

  final uploadImageState = PublishSubject<UploadImageState>();

  void uploadImageDs({String? key , String? contentType}) {
    final result = _uploadImageDS
        .uploadImageDs(key: key,contentType: contentType)
        .map((data) => UploadImageState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UploadImageState.error(error);
    }).startWith(UploadImageState.loading());
    result.listen((event) {
      if (event.isError()) {
        uploadImageState.add(UploadImageState.error(
          event.error,
          imageResponse: event.data,
        ));
      } else {
        uploadImageState.add(event);
      }
    });
  }

  @override
  void dispose() {
    uploadImageState.close();

    super.dispose();
  }
}