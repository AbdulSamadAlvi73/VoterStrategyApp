import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/models/vote_data_model.dart';
import 'package:votestrategy/provider/vote_data_provider.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

import 'widgets/voter_detail_box.dart';

class VoteDataScreen extends StatefulWidget {
  const VoteDataScreen({super.key});

  @override
  State<VoteDataScreen> createState() => _VoteDataScreenState();
}

class _VoteDataScreenState extends State<VoteDataScreen> {
  @override
  void initState() {
    // TODO: implement initState
    if (Get.isRegistered<VoteDataProvider>()) {
      Get.find<VoteDataProvider>();
    }else{
      Get.put(VoteDataProvider());
    }
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false, 
      appBar: AppBar(
        backgroundColor: DesignConst.kAppBarColor,
        foregroundColor: DesignConst.kAppBarColor,
        elevation: 0,
        title: Text('Voters Data', style: Theme.of(context).textTheme.displayMedium!.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w600
        ),),
        centerTitle: true,
      ),
      body: ScreenPadding(
        child: GetBuilder<VoteDataProvider>(
          builder: (val) {
            return ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index){
                return VoterDetailBox(voteModel: VoteModel());
              });
          }
        ),
      ),
    );
  }
}