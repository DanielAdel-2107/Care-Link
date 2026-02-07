import 'package:care_link/core/utilies/sizes/sized_config.dart';
import 'package:flutter/material.dart';

class DoctorImage extends StatelessWidget {
  const DoctorImage({
    super.key,
    required this.doctorImage,
  });

  final String doctorImage;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: SizeConfig.width * 0.05,
      child: CircleAvatar(
        radius: SizeConfig.width * 0.11,
        backgroundColor: Colors.white,
        child: CircleAvatar(
          radius: SizeConfig.width * 0.11 - 3,
          backgroundImage: NetworkImage(doctorImage),
        ),
      ),
    );
  }
}
