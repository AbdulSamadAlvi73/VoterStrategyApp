class MeetingDataModel {
  List<MeetingModel> meetingModel = [];
}

class MeetingModel {
  final String meeting;
  final String location;
  final String date;
  final String expected;
  final String status;

  MeetingModel({this.meeting = '', this.location = '', this.expected = '', this.status = '', this.date = ''});
}