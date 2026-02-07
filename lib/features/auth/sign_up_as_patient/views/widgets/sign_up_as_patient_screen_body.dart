import 'package:care_link/core/app_route/route_names.dart';
import 'package:care_link/core/utilies/extensions/app_extensions.dart';
import 'package:care_link/core/utilies/sizes/sized_config.dart';
import 'package:care_link/core/utilies/styles/app_text_styles.dart';
import 'package:care_link/features/auth/sign_in/views/widgets/have_account_or_not.dart';
import 'package:care_link/features/auth/sign_in/views/widgets/or_sign_with.dart';
import 'package:care_link/features/auth/sign_up_as_patient/view_models/cubit/sign_up_as_patient_cubit.dart';
import 'package:care_link/features/auth/sign_up_as_patient/views/widgets/pick_patient_image.dart';
import 'package:care_link/features/auth/sign_up_as_patient/views/widgets/sign_up_as_patient_button.dart';
import 'package:care_link/features/auth/sign_up_as_patient/views/widgets/sign_up_as_patient_form.dart';
import 'package:care_link/features/auth/sign_up_as_patient/views/widgets/social_sign_up.dart';
import 'package:care_link/features/patient/home/views/widgets/gradient_header.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpAsPatientScreenBody extends StatelessWidget {
  const SignUpAsPatientScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpAsPatientCubit, SignUpAsPatientState>(
      listener: (context, state) {
        if (state is SignUpSuccess || state is SignUpWithGoogleSuccess) {
          context.pushAndRemoveUntilScreen(RouteNames.signInScreen);
          CustomQuickAlert.success(
            title: 'Success',
            message: 'Account created successfully!',
          );
        } else if (state is SignUpFailure) {
          CustomQuickAlert.error(
            title: 'Error',
            message: state.errorMessage,
          );
        } else if (state is SelectWeight) {
          CustomQuickAlert.warning(
            title: 'Warning',
            message: "Please select your weight to continue.",
          );
        } else if (state is SelectHeight) {
          CustomQuickAlert.warning(
            title: 'Warning',
            message: "Please select your height to continue.",
          );
        } else if (state is SelectDateOfBirth) {
          CustomQuickAlert.warning(
            title: 'Warning',
            message: "Please select your date of birth to continue.",
          );
        } else if (state is SelectGender) {
          CustomQuickAlert.warning(
            title: 'Warning',
            message: "Please select your gender to continue.",
          );
        } else if (state is SelectBloodType) {
          CustomQuickAlert.warning(
            title: 'Warning',
            message: "Please select your blood type to continue.",
          );
        } else if (state is SelectImage) {
          CustomQuickAlert.warning(
            title: 'Warning',
            message: "Please select an image to continue.",
          );
        }
      },
      child: GradientHeader(
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.06),
              child: Column(
                children: [
                  SizedBox(height: SizeConfig.height * 0.04),
                  PickPatientImage(),
                  SizedBox(height: SizeConfig.height * 0.04),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.width * 0.06,
                      vertical: SizeConfig.height * 0.04,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 25,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Create Account",
                          style: AppTextStyles.title28PrimaryColorW500,
                        ),
                        Text(
                          "Fill your details to get started",
                          style: AppTextStyles.title16Grey,
                        ),
                        SizedBox(height: SizeConfig.height * 0.04),
                        const SignUpAsPatientForm(),
                        SizedBox(height: SizeConfig.height * 0.04),
                        SignUpButton(),
                        const OrSignWith(),
                        const SocialSingUp(),
                        SizedBox(height: SizeConfig.height * 0.02),
                        HaveAccountOrNot(
                          title: "Already have an account ? ",
                          value: "Sign In",
                          onPressed: () => context.popScreen(),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: SizeConfig.height * 0.04),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
