import 'package:care_link/core/utilies/colors/app_colors.dart';
import 'package:care_link/core/utilies/sizes/sized_config.dart';
import 'package:care_link/core/utilies/styles/app_text_styles.dart';
import 'package:care_link/features/auth/sign_up_as_doctor/models/doctor_model.dart';
import 'package:care_link/features/patient/home/views/widgets/doctor_image.dart';
import 'package:care_link/features/patient/home/views/widgets/doctor_review.dart';
import 'package:flutter/material.dart';

class DoctorCard extends StatelessWidget {
  const DoctorCard({super.key, required this.doctor});
  final DoctorModel doctor;
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: SizeConfig.height * 0.19,
          margin: EdgeInsets.only(
            top: SizeConfig.height * 0.055,
            bottom: SizeConfig.height * 0.02,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.05,
            vertical: SizeConfig.height * 0.01,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.kPrimaryColor,
                AppColors.kPrimaryColor.withOpacity(0.8),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        SizedBox(width: SizeConfig.width * 0.25),
                        Text(doctor.doctor!.name,
                            style: AppTextStyles.title22WhiteColorBold),
                      ],
                    ),
                    SizedBox(height: SizeConfig.height * 0.015),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: SizeConfig.width * 0.02,
                                vertical: SizeConfig.height * 0.005,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                  doctor.specialty.icon! +
                                      "  " +
                                      doctor.specialty.name,
                                  style: AppTextStyles.title14White),
                            ),
                          ],
                        ),
                        DoctorReview(),
                      ],
                    ),
                    SizedBox(height: SizeConfig.height * 0.01),
                    Text(
                      doctor.bio,
                      style: AppTextStyles.title14WhiteW600,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        DoctorImage(doctorImage: doctor.doctor!.image),
      ],
    );
  }
}
