import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/provider/activity_logs_provider.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/active_logs_setting/widget/log_notifier_tile.dart';
import 'package:votestrategy/utlis/helper_functions.dart';
import 'package:intl/intl.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import '../../../../../constant/design_const.dart';
import '../../../../../generic_widgets/textfield/custom_text_field.dart';

class ActiveLogsSetting extends StatefulWidget {
  const ActiveLogsSetting({super.key});

  @override
  State<ActiveLogsSetting> createState() => _ActiveLogsSettingState();
}

class _ActiveLogsSettingState extends State<ActiveLogsSetting> {
  @override
  void initState() {
    // TODO: implement initState
    Get.put(ActivityLogsProvider());
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    Get.delete<ActivityLogsProvider>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final formatter = DateFormat('dd-MM-yyyy');
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        backgroundColor: DesignConst.kAppBarColor,
        title: Text(
          'Activity Logs',
          style: Theme.of(context).textTheme.displaySmall!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ScreenPadding(
        child: GetBuilder<ActivityLogsProvider>(
          builder: (val) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextField(
                  textEditingController: TextEditingController(
                    text:
                        val.selectedDate == null
                            ? 'Select Date'
                            : formatter.format(val.selectedDate!),
                  ),
                  isReadOnly: true,
                  hint: 'Select a date',
                  label: 'Date',
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1,
                      color: DesignConst.kDropDownFieldBorderColor,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintStyle: Theme.of(context).textTheme.displayMedium!
                      .copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                  onTapCallBack:
                      () => BottomSheetsAndDialogs.showDatePickerDilog(
                        context,
                        onDateSelected: val.onChangedDate,
                      ),
                ),
                AddHeight(0.02),
                Text(
                  'Filters',
                  style: Theme.of(context).textTheme.displaySmall!.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                AddHeight(0.02),
                Row(
                  children: List.generate(val.unSelectedlogFilters.length, (
                    index,
                  ) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: GestureDetector(
                        onTap: () {
                          val.addFilter(val.unSelectedlogFilters[index]);
                        },
                        child: AnimatedContainer(
                          padding: EdgeInsets.all(8),
                          duration: Duration(milliseconds: 500),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color:
                                val.checkingFilterIfSelected(
                                      val.unSelectedlogFilters[index],
                                    )
                                    ? DesignConst.kPrimaryColor
                                    : Color(0xffE8EDF5),
                          ),
                          child: Text(
                            val.logFilterNames[index],
                            style: Theme.of(
                              context,
                            ).textTheme.displaySmall!.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color:
                                  val.checkingFilterIfSelected(
                                        val.unSelectedlogFilters[index],
                                      )
                                      ? DesignConst.kLighyTextColor
                                      : DesignConst.kDarkTextColor,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                AddHeight(0.03),

                Expanded(
                  child: ListView.builder(
                    itemCount: 5,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return LogNotifierTile(
                        notifiType: LogNotifier.userLogged,
                        notificationTitle: '2024-07-26',
                        notificationSubtitle: 'SMS campaign launched',
                        notificationTime: DateTime.now(),
                      );
                    },
                  ),
                ),

                Align(
                  alignment: Alignment.bottomRight,
                  child: GestureDetector(
                    onTap: () {
                      HelperFunctions.showNotification(
                        'Export Button Called',
                        type: ToastificationType.success,
                      );
                    },
                    child: AnimatedContainer(
                      padding: EdgeInsets.all(16),
                      duration: Duration(milliseconds: 500),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: DesignConst.kPrimaryColor,
                      ),
                      child: RichText(text: TextSpan(
                        children: [
                          WidgetSpan(child: Icon(Icons.insert_drive_file_outlined, color: Colors.white,)),
                          TextSpan(text: '  '),
                          TextSpan(
                            text: 'Export',
                        
                        style: Theme.of(
                          context,
                        ).textTheme.displaySmall!.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: DesignConst.kLighyTextColor,
                        ),
                          )
                        ]
                      ))
                    ),
                  ),
                ),
                AddHeight(0.06)
              ],
            );
          },
        ),
      ),
    );
  }
}
