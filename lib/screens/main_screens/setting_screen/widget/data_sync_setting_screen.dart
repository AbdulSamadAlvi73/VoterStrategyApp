import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import 'package:votestrategy/constant/design_const.dart' show DesignConst;
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/utlis/helper_functions.dart';
import '../../../../utlis/helper_widgets/add_height.dart';

class DataSyncSettingScreen extends StatelessWidget {
  const DataSyncSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        backgroundColor: DesignConst.kAppBarColor,
        title: Text(
          'Settings',
          style: Theme.of(context).textTheme.displayLarge!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ScreenPadding(child: 
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Text('Sync Status', style: Theme.of(context).textTheme.displayLarge!.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),),
              AddHeight(0.02),
              ListTile(
                contentPadding: EdgeInsets.zero,
                onTap: (){
                  HelperFunctions.showNotification('button tapped', type: ToastificationType.success);
                },
                leading: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Color(0xffF0F2F5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.check_circle_outline_rounded),
                ),
                title: Text('All Data Synced', style: Theme.of(context).textTheme.displayLarge!.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),),
              trailing: Icon(Icons.refresh_sharp),
              ),
              AddHeight(0.02),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('Voter Data', style: Theme.of(context).textTheme.displayLarge!.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),),
              subtitle: Text('May 29, 2025 9:45AM', style: Theme.of(context).textTheme.displayLarge!.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color(0xff61758A),
              ),),
              ),
               AddHeight(0.02),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('Task Updates', style: Theme.of(context).textTheme.displayLarge!.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),),
              subtitle: Text('May 29, 2025 9:45AM', style: Theme.of(context).textTheme.displayLarge!.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color(0xff61758A),
              ),),
              ),
              Expanded(child: SizedBox()),
              Align(
                alignment: Alignment.bottomCenter,
                child: CustomButton(title: 'Confrim', onTap: (){
                  AppNavigation.goBack();
                }),
              ),
              AddHeight(0.06)
      ],)),
    );
  }
}