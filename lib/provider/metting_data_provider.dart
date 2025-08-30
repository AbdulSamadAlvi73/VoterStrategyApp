import 'package:get/get.dart';

import '../models/meeting_data_model.dart';

class MeetingDataProvider extends GetxController {
  final List<MeetingModel> _meetingList = [
    MeetingModel(
      meeting: 'Meeting ha',
      date: '06/20/2024',
      status: 'Schedule',
      location: 'karachi',
      expected: ''
    ),

    MeetingModel(
      meeting: 'kal aana ha',
      date: '06/20/2024',
      status: 'Schedule',
      location: 'karachi',
      expected: ''
    ),

    MeetingModel(
      meeting: 'vote Metting',
      date: '06/20/2024',
      status: 'Schedule',
      location: 'karachi',
      expected: ''
    ),

    MeetingModel(
      meeting: 'do it',
      date: '06/20/2024',
      status: 'Schedule',
      location: 'karachi',
      expected: ''
    )
  ];
  List<MeetingModel> get meetingList => _meetingList;

  List<MeetingModel> _filteredMeetingList = [];
  List<MeetingModel> get filteredMeetingList => _filteredMeetingList;

  void filterSearch(String query) {
    final filtered =
        _meetingList
            .where((item) => item.meeting.toLowerCase().contains(query.toLowerCase()))
            .toList();

    _filteredMeetingList = filtered;

    update();
  }

  @override
  void onInit() {
    // TODO: implement onInit
    _filteredMeetingList = meetingList;
    super.onInit();
  }
}
