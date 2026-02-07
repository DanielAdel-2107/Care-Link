import 'package:care_link/core/app_route/route_names.dart';
import 'package:care_link/core/cache/cache_helper.dart';
import 'package:care_link/core/di/dependancy_injection.dart';
import 'package:care_link/core/utilies/colors/app_colors.dart';
import 'package:care_link/core/utilies/extensions/app_extensions.dart';
import 'package:care_link/core/utilies/sizes/sized_config.dart';
import 'package:care_link/core/utilies/styles/app_text_styles.dart';
import 'package:care_link/features/auth/sign_up_as_patient/models/emergency_contact_model.dart';
import 'package:care_link/features/auth/sign_up_as_patient/models/patient_model.dart';
import 'package:care_link/features/patient/profile/views/screens/profile_screen.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.center,
            colors: [
              AppColors.kPrimaryColor,
              AppColors.kPrimaryColor.withOpacity(0.7),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.all(SizeConfig.width * 0.04),
            children: [
              _Header(),
              SizedBox(height: SizeConfig.height * 0.03),
              _SectionTitle(title: "Account"),
              _SettingsTile(
                icon: Icons.person_outline,
                title: "Profile",
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) {
                      return PatientProfileScreen(
                        patient: getIt<CacheHelper>().getPatientModel()!,
                      );
                    },
                  ));
                },
              ),
              _SettingsTile(
                icon: Icons.favorite_border,
                title: "My Doctors",
                subtitle: "Doctors you connected with",
                onTap: () {},
              ),
              SizedBox(height: SizeConfig.height * 0.03),
              _SectionTitle(title: "App"),
              _SettingsTile(
                icon: Icons.privacy_tip_outlined,
                title: "Privacy Policy",
                onTap: () {},
              ),
              _SettingsTile(
                icon: Icons.star_rate_outlined,
                title: "Rate Us",
                onTap: () {},
              ),
              _SettingsTile(
                icon: Icons.info_outline,
                title: "About",
                onTap: () {},
              ),
              SizedBox(height: SizeConfig.height * 0.03),
              _SectionTitle(title: "Support"),
              _SettingsTile(
                icon: Icons.contact_support_outlined,
                title: "Contact Us",
                onTap: () {},
              ),
              SizedBox(height: SizeConfig.height * 0.04),
              _LogoutButton(),
            ],
          ),
        ),
      ),
    );
  }
}

/* ===================== HEADER ===================== */

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.settings, color: Colors.white, size: 28),
        SizedBox(width: 10),
        Text(
          "Settings",
          style: AppTextStyles.title22WhiteColorBold,
        ),
      ],
    );
  }
}

/* ===================== SECTION TITLE ===================== */

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: SizeConfig.height * 0.015,
      ),
      child: Text(
        title,
        style: AppTextStyles.title16BlackW500,
      ),
    );
  }
}

/* ===================== TILE ===================== */

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: SizeConfig.height * 0.015),
        padding: EdgeInsets.all(SizeConfig.width * 0.04),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.kPrimaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: AppColors.kPrimaryColor,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.title16Black),
                  if (subtitle != null) ...[
                    SizedBox(height: 4),
                    Text(subtitle!, style: AppTextStyles.title12Grey),
                  ],
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

/* ===================== LOGOUT ===================== */

class _LogoutButton extends StatefulWidget {
  @override
  State<_LogoutButton> createState() => _LogoutButtonState();
}

class _LogoutButtonState extends State<_LogoutButton> {
  bool _isLoading = false;

  Future<void> _handleLogout(BuildContext context) async {
    setState(() {
      _isLoading = true;
    });

    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.kPrimaryColor),
          ),
        );
      },
    );

    try {
      await Supabase.instance.client.auth.signOut();
      await getIt<CacheHelper>().clearData();
      final cacheHelper = getIt<CacheHelper>();
      cacheHelper.clearData();
      if (mounted) {
        Navigator.of(context).pop(); // Close loading
      }
      if (mounted) {
        context.pushAndRemoveUntilScreen(RouteNames.signInScreen);
        CustomQuickAlert.success(
          title: 'Success',
          message: "Logged out successfully",
        );
      }
    } catch (e) {
      // Handle error (e.g., API failure)
      if (mounted) {
        Navigator.of(context).pop(); // Close loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('خطأ في تسجيل الخروج: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: _isLoading ? null : () => _handleLogout(context),
      child: Container(
        padding: EdgeInsets.all(SizeConfig.width * 0.04),
        decoration: BoxDecoration(
          color: Colors.red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoading)
              const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                ),
              )
            else ...[
              const Icon(Icons.logout, color: Colors.red),
              const SizedBox(width: 8),
            ],
            Text(
              _isLoading ? "Logging out..." : "Log Out",
              style: AppTextStyles.title16Black.copyWith(color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
