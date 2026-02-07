import 'package:care_link/core/utilies/styles/app_text_styles.dart';
import 'package:care_link/features/auth/sign_up_as_patient/view_models/cubit/sign_up_as_patient_cubit.dart';
import 'package:care_link/features/auth/sign_up_as_patient/views/widgets/pick_date_of_birth.dart';
import 'package:care_link/features/auth/sign_up_as_patient/views/widgets/select_patient_gender.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:care_link/core/components/custom_text_form_field_with_title.dart';
import 'package:care_link/core/utilies/sizes/sized_config.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SignUpAsPatientForm extends StatelessWidget {
  const SignUpAsPatientForm({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<SignUpAsPatientCubit>();
    return Form(
      key: cubit.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Name
          CustomTextFormFieldWithTitle(
            title: "User Name",
            hintText: "enter your user name",
            prefixIcon: CupertinoIcons.person,
            keyboardType: TextInputType.name,
            controller: cubit.userNameController,
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          // Email
          CustomTextFormFieldWithTitle(
            title: "Email",
            hintText: "enter your email",
            prefixIcon: CupertinoIcons.mail,
            keyboardType: TextInputType.emailAddress,
            controller: cubit.emailController,
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          // Phone Number
          CustomTextFormFieldWithTitle(
            title: "Phone Number",
            hintText: "enter your phone number",
            maxLength: 11,
            prefixIcon: CupertinoIcons.phone,
            keyboardType: TextInputType.phone,
            controller: cubit.phoneController,
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          // Password
          CustomTextFormFieldWithTitle(
            title: "Password",
            hintText: "enter your password",
            prefixIcon: CupertinoIcons.padlock,
            isPassword: true,
            keyboardType: TextInputType.visiblePassword,
            controller: cubit.passwordController,
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          // Date of Birth
          PickDateOfBirth(
            cubit: cubit,
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          SelectPatientGender(),
          SizedBox(height: SizeConfig.height * 0.01),
          CustomTextFormFieldWithTitle(
            enableValidator: false,
            title: "Blood Type",
            hintText: "enter your blood type",
            prefixIcon: CupertinoIcons.drop,
            keyboardType: TextInputType.text,
            onChanged: (value) {
              cubit.bloodType = value;
            },
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          CustomTextFormFieldWithTitle(
            enableValidator: false,
            title: "Height",
            hintText: "enter your height in cm",
            prefixIcon: FontAwesomeIcons.ruler,
            keyboardType: TextInputType.number,
            onChanged: (value) {
              cubit.height = double.tryParse(value);
            },
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          // Weight
          CustomTextFormFieldWithTitle(
            enableValidator: false,
            title: "Weight",
            hintText: "enter your weight in kg",
            prefixIcon: Icons.scale,
            keyboardType: TextInputType.number,
            onChanged: (value) {
              cubit.weight = double.tryParse(value);
            },
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          // Emergency Contact
          Text('Emergency Contact',
              style: AppTextStyles.title18PrimaryColorW500),
          SizedBox(height: SizeConfig.height * 0.005),
          CustomTextFormFieldWithTitle(
            title: "Contact Name",
            hintText: "enter contact name",
            prefixIcon: CupertinoIcons.person_2,
            keyboardType: TextInputType.phone,
            controller: cubit.emergencyContactNameController,
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          CustomTextFormFieldWithTitle(
            title: "Contact Relationship",
            hintText: "enter contact relationship",
            prefixIcon: CupertinoIcons.reply_all,
            keyboardType: TextInputType.text,
            controller: cubit.emergencyContactrelationshipController,
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          CustomTextFormFieldWithTitle(
            title: "Contact Number",
            hintText: "enter contact number",
            maxLength: 11,
            prefixIcon: CupertinoIcons.phone_solid,
            keyboardType: TextInputType.phone,
            controller: cubit.emergencyContactPhoneController,
          ),
        ],
      ),
    );
  }
}
