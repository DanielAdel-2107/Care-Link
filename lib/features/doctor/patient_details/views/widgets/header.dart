import 'package:care_link/core/utilies/sizes/sized_config.dart';
import 'package:care_link/core/utilies/styles/app_text_styles.dart';
import 'package:care_link/features/auth/sign_up_as_patient/models/patient_model.dart';
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final PatientModel patient;

  const Header({required this.patient});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.04,
          vertical: SizeConfig.height * 0.02),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.white.withOpacity(0.25)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: SizeConfig.width * 0.12,
            backgroundImage: NetworkImage(patient.patient!.image),
          ),
          SizedBox(width: SizeConfig.width * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  patient.patient!.name,
                  style: AppTextStyles.title20WhiteW500,
                ),
                Text(
                  patient.patient!.email,
                  style: AppTextStyles.title14White,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
