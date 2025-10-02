import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateTimeUtil{
  static final displayDateFormat = DateFormat('MM/dd/yyyy');
 static final serverDateFormat = DateFormat('yyyy-MM-dd');

  static DateTime parseTime(String timeString, {DateTime? selectedDay}) {
    // Define the date format
    final format = DateFormat.jm(); // 'jm' is the pattern for 6:00 PM

    // Parse the time string into a DateTime object
    DateTime time = format.parse(timeString);
    print(time);
    // Get the current date
    DateTime now = selectedDay ?? DateTime.now();

    // Combine the current date with the parsed time
    DateTime dateTime =  DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    return dateTime;
  }

  static String applyTimeForServer() => DateFormat('yyyy-M-d h:mm a').format(DateTime.now());

 static Future<DateTime?> openDatePicker(
      {required BuildContext context, DateTime? selectedDate, DateTime? firstDate, DateTime? endDate }) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime.now(),
      lastDate: endDate ?? DateTime(2101),
    );

    return picked;
  }
}

extension DateTimeX on DateTime{
  String toDisplayText() {
    return DateTimeUtil.displayDateFormat.format(this);
  }

  String toSubmitText() {
    return DateTimeUtil.serverDateFormat.format(this);
  }
}

extension StringDateTimeX on String{
   DateTime toDateTime(){
     return DateTimeUtil.serverDateFormat.parse(this);
   }
}