import 'package:e_hospital/shared/domain/entities/entities.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// ignore_for_file: prefer_const_constructors

abstract class AppointmentState {
  const AppointmentState();
}

class AppointmentInitial extends AppointmentState {
  const AppointmentInitial();
}

class AppointmentLoading extends AppointmentState {
  const AppointmentLoading();
}

class DoctorListLoaded extends AppointmentState {
  const DoctorListLoaded(this.doctors);
  final List<DoctorProfileEntity> doctors;
}

class AppointmentsLoaded extends AppointmentState {
  const AppointmentsLoaded(this.appointments);
  final List<AppointmentEntity> appointments;
}

class AppointmentBookedState extends AppointmentState {
  const AppointmentBookedState(this.appointment);
  final AppointmentEntity appointment;
}

class AppointmentFailure extends AppointmentState {
  const AppointmentFailure(this.message);
  final String message;
}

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
