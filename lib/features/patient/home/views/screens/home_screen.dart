import 'package:care_link/core/app_route/route_names.dart';
import 'package:care_link/core/cache/cache_helper.dart';
import 'package:care_link/core/components/custom_text_form_field.dart';
import 'package:care_link/core/di/dependancy_injection.dart';
import 'package:care_link/core/utilies/colors/app_colors.dart';
import 'package:care_link/core/utilies/extensions/app_extensions.dart';
import 'package:care_link/core/utilies/sizes/sized_config.dart';
import 'package:care_link/core/utilies/styles/app_text_styles.dart';
import 'package:care_link/features/auth/sign_up_as_doctor/views/widgets/custom_failure_message.dart';
import 'package:care_link/features/patient/doctor_details/views/screens/doctor_details_screen.dart';
import 'package:care_link/features/patient/home/view_models/cubit/doctors_cubit.dart';
import 'package:care_link/features/patient/home/views/widgets/custom_loading_indicator.dart';
import 'package:care_link/features/patient/home/views/widgets/doctor_card.dart';
import 'package:care_link/features/patient/home/views/widgets/gradient_header.dart';
import 'package:care_link/features/patient/settings/views/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PatientHomeScreen extends StatelessWidget {
  const PatientHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PatientHomeScreenBody(),
      floatingActionButton: FloatingActionButton(
          backgroundColor: AppColors.kPrimaryColor,
          child: Icon(FontAwesomeIcons.airbnb,
              size: SizeConfig.width * 0.06, color: Colors.white),
          onPressed: () {
            // Navigator.pushNamed(context, RouteNames.signUpAsDoctorScreen);
          }),
    );
  }
}

class PatientHomeScreenBody extends StatelessWidget {
  const PatientHomeScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final userModel = getIt<CacheHelper>().getPatientModel()!.patient;
    return GradientHeader(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.03,
          vertical: SizeConfig.height * 0.01,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(),
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(
                      userModel!.image,
                    ),
                    radius: SizeConfig.width * 0.08,
                  ),
                ),
                SizedBox(width: SizeConfig.width * 0.03),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Hello, ${userModel.name}",
                        style: AppTextStyles.title20WhiteW500),
                    Text("Book your doctor today",
                        style: AppTextStyles.title14White),
                  ],
                ),
                Spacer(),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SettingsScreen(),
                    ),
                  ),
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
              "Find Your Desired",
              style: AppTextStyles.title16White400,
            ),
            Text(
              "Doctors near you",
              style: AppTextStyles.title24WhiteW500,
            ),
            SizedBox(height: SizeConfig.height * 0.012),
            Row(
              children: [
                Expanded(
                  child: CustomTextFormField(
                    hintText: "Search for a doctor",
                    prefixIcon: Icons.search,
                  ),
                ),
                SizedBox(width: SizeConfig.width * 0.03),
                Container(
                  padding: EdgeInsets.all(SizeConfig.width * 0.03),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    Icons.filter_list,
                    color: Colors.white,
                    size: SizeConfig.width * 0.07,
                  ),
                ),
              ],
            ),
            SizedBox(height: SizeConfig.height * 0.02),
            DoctorsListView()
          ],
        ),
      ),
    );
  }
}

class DoctorsListView extends StatelessWidget {
  const DoctorsListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<DoctorsCubit, DoctorsState>(
        builder: (context, state) {
          if (state is GetDoctorsLoading) {
            return CustomLoadingIndicator();
          }
          if (state is GetDoctorsFailure) {
            return CustomFailureMesage(errorMessage: state.errorMessage);
          }
          var doctorsCubit = context.read<DoctorsCubit>();
          return ListView.builder(
            itemCount: doctorsCubit.doctors.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  context.pushScreen(RouteNames.doctorDetailsScreen,
                      arguments: doctorsCubit.doctors[index].toJson());
                  // Navigator.push(context, MaterialPageRoute(
                  //   builder: (context) {
                  //     return DoctorProfileScreen(
                  //       doctor: doctorsCubit.doctors[index],
                  //     );
                  //   },
                  // ));
                },
                child: DoctorCard(
                  doctor: doctorsCubit.doctors[index],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
