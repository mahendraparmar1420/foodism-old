import 'package:flutter/cupertino.dart';

timezone(_date) {
  var date = "";

  if (_date != null) {
    try {
      var strToDateTime = DateTime.parse(_date.toString());
      final convertLocal = strToDateTime.toLocal();
      final time = DateTime.now().toLocal();
      var count = time.difference(convertLocal).inMinutes;
      var second = time.difference(convertLocal).inSeconds;

      ///Second
      if (second < 60) {
        print("Entered");
        var now = DateTime.now().toLocal();
        var mm = now.difference(convertLocal).inSeconds;
        print("MM : = $mm");
        if (mm <= 5) {
          date = "just now";
        } else {
          date = "$mm" " second ago";
        }
      }

      ///mnt
      else if (count < 60) {
        var now = DateTime.now().toLocal();
        var mm = now.difference(convertLocal).inMinutes;
        if (mm <= 1) {
          date = "1 minute ago";
        } else {
          date = "$mm" " minutes ago";
        }
      }

      ///hr
      if (count > 60 && count < 1080) {
        var now = DateTime.now();
        var mm = now.difference(convertLocal).inHours;
        if (mm <= 1) {
          date = "1 hour ago";
        } else {
          date = "$mm" " hours ago";
        }
      }

      ///day
      else if (count > 1080) {
        var now = DateTime.now();
        var mm = now.difference(convertLocal).inDays;
        if (mm <= 1) {
          date = "1 day ago";
        } else {
          date = "$mm" " days ago";
        }

        ///month
        if (mm >= 30 && mm < 60) {
          date = "1 month ago";
        }
        if (mm >= 60) {
          var now = DateTime.now();
          var mm = now.difference(convertLocal).inDays;
          var month = mm / 30;
          var sp = month.toString().split(".").first;
          date = "$sp" " months ago";

          ///Year
          if (int.parse(sp.toString()) == 12) {
            date = "1 year ago";
          }
          if (int.parse(sp.toString()) > 12 && int.parse(sp.toString()) < 24) {
            date = "1 year ago";
          }
          if (int.parse(sp.toString()) >= 24) {
            var year = int.parse(sp.toString()) / 12;
            var yr = year.toString().split(".").first;
            date = "$yr" " years ago";
          }
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }
  return date;
}
