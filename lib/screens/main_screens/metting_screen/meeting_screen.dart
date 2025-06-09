import 'package:flutter/material.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/models/meeting_data_model.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/routing/app_route_names.dart';
import 'package:votestrategy/screens/main_screens/metting_screen/widgets/meeting_detail_box.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';

class MeetingScreen extends StatefulWidget {
  final bool isUserHaveHighAccess;
  const MeetingScreen({super.key, required this.isUserHaveHighAccess});

  @override
  State<MeetingScreen> createState() => _MeetingScreenState();
}

class _MeetingScreenState extends State<MeetingScreen> {
  List<String> allItems = [
    'Apple',
    'Banana',
    'Orange',
    'Grapes',
    'Mango',
    'Pineapple',
  ];

  List<String> filteredItems = [];

  @override
  void initState() {
    super.initState();
    filteredItems = allItems;
  }

  void _filterSearch(String query) {
    final filtered =
        allItems
            .where((item) => item.toLowerCase().contains(query.toLowerCase()))
            .toList();

    setState(() {
      filteredItems = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        backgroundColor: DesignConst.kAppBarColor,
        title: Text(
          'Meeting',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: ScreenPadding(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              TextField(
                onChanged: _filterSearch,
                style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                decoration: InputDecoration(
                  hintText: 'Search Metting',
                  hintStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff9A9A9A),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(width: 1, color: Color(0xff9A9A9A)),
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  suffixIcon: Icon(Icons.search, color: Color(0xff9A9A9A)),
                ),
              ),
              AddHeight(0.04),
              if(widget.isUserHaveHighAccess) ...[
              CustomButton(title: 'Schedule New Meeting', onTap: (){
                AppNavigation.navigateTo(AppRoutesNames.createMeetingScreen);
              }, setWidth: 0.55 ,style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: DesignConst.kLighyTextColor
              ),),
              AddHeight(0.04),
              ],
              ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: filteredItems.length,
                itemBuilder: (context, index) {
                  return MeetingDetailBox(meetingModel: MeetingModel(), isLoading: false);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}