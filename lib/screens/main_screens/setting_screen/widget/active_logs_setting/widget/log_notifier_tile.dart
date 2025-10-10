import 'package:flutter/material.dart';
import 'package:votestrategy/generic_widgets/image/app_asset_image.dart';
import 'package:votestrategy/services/image_service/app_images.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import '../../../../../../provider/activity_logs_provider.dart';

class LogNotifierTile extends StatelessWidget {
  final LogNotifier notifiType;
  final String notificationTitle;
  final String notificationSubtitle;
  final DateTime notificationTime;
  const LogNotifierTile({
    super.key,
    required this.notifiType,
    required this.notificationTitle,
    required this.notificationSubtitle,
    required this.notificationTime,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xffE8EDF5),
        ),
        child: AppAssetImage(
          imagePath:
              notifiType == LogNotifier.sMSCampaign
                  ? AppImages.smsCampaign
                  : notifiType == LogNotifier.voterData
                  ? AppImages.navUnSelectedVoteDataIcon
                  : notifiType == LogNotifier.userLogged
                  ? AppImages.navUnSelectedVoteDataIcon
                  : AppImages.imagePlaceHolderIcon,
        ),
      ),
      title: Text(
        notificationTitle,
        style: Theme.of(context).textTheme.displaySmall!.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            notificationTitle,
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xff4A739C),
            ),
          ),
          AddHeight(0.01),
          Text(
            notificationTime.toString(),
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xff4A739C),
            ),
          ),
        ],
      ),
      trailing: Container(
        height: 10,
        width: 10,
        decoration: BoxDecoration(
          color: Color(0xff088738),
          shape: BoxShape.circle
        ),
      ),
    );
  }
}
