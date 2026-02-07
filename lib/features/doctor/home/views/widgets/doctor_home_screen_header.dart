import 'package:care_link/core/app_route/route_names.dart';
import 'package:care_link/core/cache/cache_helper.dart';
import 'package:care_link/core/di/dependancy_injection.dart';
import 'package:care_link/core/utilies/extensions/app_extensions.dart';
import 'package:care_link/core/utilies/sizes/sized_config.dart';
import 'package:care_link/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class DoctorHomeScreenHeader extends StatelessWidget {
  const DoctorHomeScreenHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final doctorModel = getIt<CacheHelper>().getDoctorModel()!.doctor;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              child: CircleAvatar(
                backgroundImage: NetworkImage(
                  doctorModel!.image,
                ),
                radius: SizeConfig.width * 0.08,
              ),
            ),
            SizedBox(width: SizeConfig.width * 0.03),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Hello, Dr. ${doctorModel.name}",
                    style: AppTextStyles.title20WhiteW500),
                Text("Manage your patients today",
                    style: AppTextStyles.title14White),
              ],
            ),
            Spacer(),
            GestureDetector(
              onTap: () {
                context.pushScreen(RouteNames.settingsScreen);
              },
              child: Badge(
                backgroundColor: Colors.red,
                smallSize: SizeConfig.width * 0.03,
                child: Icon(
                  Icons.settings_outlined,
                  color: Colors.white,
                  size: SizeConfig.width * 0.08,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: SizeConfig.height * 0.012),
        Text(
          "Manage Your",
          style: AppTextStyles.title16White400,
        ),
        Text(
          "Patients",
          style: AppTextStyles.title24WhiteW500,
        ),
      ],
    );
  }
}
