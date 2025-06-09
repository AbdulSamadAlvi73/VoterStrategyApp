import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/models/canvass_data_model.dart';
import 'package:votestrategy/provider/canvass_data_provider.dart';
import '../../../constant/design_const.dart';
import 'widget/canvass_detail_box.dart';

class CanvassScreen extends StatefulWidget {
  const CanvassScreen({super.key});

  @override
  State<CanvassScreen> createState() => _CanvassScreenState();
}

class _CanvassScreenState extends State<CanvassScreen> {
  @override
  void initState() {
    // TODO: implement initState
    if (Get.isRegistered<CanvassDataProvider>()) {
      Get.find<CanvassDataProvider>();
    } else {
      Get.put(CanvassDataProvider());
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: DesignConst.kAppBarColor,
        title: Text(
          'Canvassing',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: ScreenPadding(
        child: GetBuilder<CanvassDataProvider>(
          builder: (val) {
            return ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return CanvassDetailBox(canvassModel: CanvassModel());
              },
            );
          },
        ),
      ),
    );
  }
}
