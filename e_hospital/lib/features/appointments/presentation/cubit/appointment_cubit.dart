import 'package:e_hospital/features/appointments/presentation/cubit/appointment_state.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// ignore_for_file: prefer_const_constructors

class AppointmentCubit extends Cubit<AppointmentState> {
  AppointmentCubit({required this.appointmentRepository})
      : super(const AppointmentInitial());

  final AppointmentRepository appointmentRepository;

  Future<void> loadDoctors([String? doctorType]) async {
    emit(const AppointmentLoading());
    try {
      final list = doctorType != null && doctorType.isNotEmpty
          ? await appointmentRepository.getDoctorsByType(doctorType)
          : await appointmentRepository.getAllApprovedDoctors();
      emit(DoctorListLoaded(list));
    } on Exception catch (e) {
      emit(AppointmentFailure(e.toString()));
    }
  }

  Future<void> loadUserAppointments(String userId, String role) async {
    emit(const AppointmentLoading());
    try {
      final list = await appointmentRepository.getAppointmentsForUser(
        userId,
        role,
      );
      emit(AppointmentsLoaded(list));
    } on Exception catch (e) {
      emit(AppointmentFailure(e.toString()));
    }
  }

  Future<void> bookAppointment({
    required String patientId,
    required String doctorId,
    required DateTime appointmentDate,
    required String timeSlot,
    required String doctorType,
    required double consultationFee,
    String? reason,
  }) async {
    emit(const AppointmentLoading());
    try {
      final appt = await appointmentRepository.bookAppointment(
        patientId: patientId,
        doctorId: doctorId,
        appointmentDate: appointmentDate,
        timeSlot: timeSlot,
        doctorType: doctorType,
        consultationFee: consultationFee,
        reason: reason,
      );
      emit(AppointmentBookedState(appt));
    } on Exception catch (e) {
      emit(AppointmentFailure(e.toString()));
    }
  }
}
