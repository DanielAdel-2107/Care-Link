import 'package:care_link/core/utilies/sizes/sized_config.dart';
import 'package:care_link/core/utilies/styles/app_text_styles.dart';
import 'package:care_link/features/auth/sign_up_as_patient/models/emergency_contact_model.dart';
import 'package:care_link/features/doctor/patient_details/views/widgets/custom_divider.dart';
import 'package:care_link/features/doctor/patient_details/views/widgets/info_row.dart';
import 'package:care_link/features/doctor/patient_details/views/widgets/white_card.dart';
import 'package:flutter/material.dart';

class EmergencyContactCard extends StatelessWidget {
  final EmergencyContactModel contact;

  const EmergencyContactCard({
    super.key,
    required this.contact,
  });
  @override
  Widget build(BuildContext context) {
    return WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Emergency Contact", style: AppTextStyles.title16BlackW500),
          SizedBox(height: SizeConfig.height * 0.02),
          InfoRow(label: "Name", value: contact.name),
          CustomDivider(),
          InfoRow(label: "Relationship", value: contact.relationship),
          CustomDivider(),
          InfoRow(label: "Phone", value: contact.phone),
        ],
      ),
    );
  }
}
