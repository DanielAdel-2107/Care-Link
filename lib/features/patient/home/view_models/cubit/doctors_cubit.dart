import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:care_link/core/di/dependancy_injection.dart';
import 'package:care_link/features/auth/sign_up_as_doctor/models/doctor_model.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'doctors_state.dart';

class DoctorsCubit extends Cubit<DoctorsState> {
  DoctorsCubit() : super(DoctorsInitial()) {
    getDoctorsList();
  }
//--> Variables
  List<DoctorModel> doctors = [];
  final supabase = getIt<SupabaseClient>();
//--> Methods
  // get doctors list
  getDoctorsList() async {
    try {
      emit(GetDoctorsLoading());
      final response = await supabase.from('doctors').select('''
      *,
      users (*),
      doctor_specialties (*)
    ''');
      log(response.toString());
      doctors = (response as List)
          .map<DoctorModel>((e) => DoctorModel.fromJson(e))
          .toList();
      emit(GetDoctorsSuccess());
    } on Exception catch (e) {
      emit(GetDoctorsFailure(errorMessage: e.toString()));
    }
  }
}
