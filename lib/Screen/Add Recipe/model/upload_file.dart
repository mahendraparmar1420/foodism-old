import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'dart:io';


class UploadFile {
  bool? success;
  String? message;
  bool? isUploaded;

  Future call(String? url, File image) async {
    print("U1");
    try {
      print("U2 ${image.path}");
      Uint8List bytes = await image.readAsBytes();
      print("U3  ${bytes.length}");
      final response = await http
          .put(
        Uri.parse(url!),
        body: bytes,
      );
      print("U4   ${response.body}");

      print("U4   ${response.statusCode}");
      print(response.body);

      return response.statusCode;
    } catch (e) {
      print("Error !!!!!!!!!!!!!!${e.toString()}");
      throw (e);
    }
  }
}
