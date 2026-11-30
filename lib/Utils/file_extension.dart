class FileExtension {

  ///Check File extensions
  static Future checkFileExtension(file) async {
    var format = file
        .toString()
        .split(".")
        .last;
    var type = '';
    if (format == "mp4") {
      type = "mp4";
      return type;
    }
    else if (format == "mpeg") {
      type = "mpeg";
      return type;
    }
    else if (format == "webm") {
      type = "webm";
      return type;
    }
    else if (format == "x-ms-wmv") {
      type = "x-ms-wmv";
      return type;
    }
    else if (format == "ogg") {
      type = "ogg";
      return type;
    }
    else if (format == "mkv") {
      type = "mkv";
      return type;
    }
    return type;

    //
    // if (format == "png" ||
    //     format == "jpg" ||
    //     format == "jpeg" ||
    //     format == "pjpeg" ||
    //     format == "x-png" ||
    //     format == "gif") {
    //   type = "image";
    //   return type;
    // }

  }


}