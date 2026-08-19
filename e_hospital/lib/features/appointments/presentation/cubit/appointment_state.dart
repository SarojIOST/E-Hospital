// ignore_for_file: prefer_const_constructors
import 'package:e_hospital/shared/domain/entities/entities.dart';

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
