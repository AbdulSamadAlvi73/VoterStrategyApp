import 'package:flutter/material.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/models/voter_lookup_data_model.dart';
import 'package:votestrategy/screens/main_screens/voter_lookup_screen/widgets/voter_lookup_detail_box.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart'
    show AddHeight;

class VoterLookupScreen extends StatefulWidget {
  const VoterLookupScreen({super.key});

  @override
  State<VoterLookupScreen> createState() => _VoterLookupScreenState();
}

class _VoterLookupScreenState extends State<VoterLookupScreen> {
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
        surfaceTintColor: Colors.transparent,
        backgroundColor: DesignConst.kAppBarColor,
        title: Text(
          'Voter’s Lookup',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: ScreenPadding(
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                onChanged: _filterSearch,
                style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                decoration: InputDecoration(
                  hintText: 'Search by name, CNIC, phone, voter ID',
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
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: allItems.length,
                itemBuilder: (context,index){
                  return VoterLookupDetailBox(model: VoterLookupModel(),);
                }
                )
            ],
          ),
        ),
      ),
    );
  }
}
