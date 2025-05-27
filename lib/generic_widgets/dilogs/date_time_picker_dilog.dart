import 'package:date_picker_plus/date_picker_plus.dart';
import 'package:flutter/material.dart';

class DateTimePickerDilog extends StatelessWidget {
  final Function(DateTime) onDateSelected;
  const DateTimePickerDilog({super.key, required this.onDateSelected});
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 350,
      child: RangeDatePicker(
        // centerLeadingDate: true,
        initialPickerType: PickerType.days,
        padding: EdgeInsets.zero,
        initialDate: DateTime.now(),
        daysOfTheWeekTextStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w400
        ),
        minDate: DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
        maxDate: DateTime(DateTime.now().year, DateTime.now().month + 2, DateTime.now().day),
        onStartDateChanged: (value) {
          onDateSelected(value);
        },
      ),
    );
  }
}