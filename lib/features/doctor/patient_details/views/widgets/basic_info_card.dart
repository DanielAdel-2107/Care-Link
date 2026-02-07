import 'package:care_link/features/auth/sign_up_as_patient/models/patient_model.dart';
import 'package:care_link/features/doctor/patient_details/views/widgets/custom_divider.dart';
import 'package:care_link/features/doctor/patient_details/views/widgets/info_row.dart';
import 'package:care_link/features/doctor/patient_details/views/widgets/white_card.dart';
import 'package:flutter/material.dart';

class BasicInfoCard extends StatelessWidget {
  final PatientModel patient;

  const BasicInfoCard({required this.patient});

  @override
  Widget build(BuildContext context) {
    return WhiteCard(
      child: Column(
        children: [
          InfoRow(label: "Gender", value: patient.gender),
          CustomDivider(),
          InfoRow(label: "Date of Birth", value: patient.dateOfBirth),
          CustomDivider(),
          InfoRow(label: "Blood Type", value: patient.bloodType),
          CustomDivider(),
          InfoRow(label: "Weight", value: "${patient.weight} kg"),
          CustomDivider(),
          InfoRow(label: "Height", value: "${patient.height} cm"),
        ],
      ),
    );
  }
}
