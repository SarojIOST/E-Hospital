import 'package:e_hospital/shared/domain/entities/entities.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class AppointmentEvent {
  const AppointmentEvent();
}

class LoadDoctorList extends AppointmentEvent {
  const LoadDoctorList({this.doctorType});
  final String? doctorType;
}

class LoadUserAppointments extends AppointmentEvent {
  const LoadUserAppointments({required this.userId, required this.role});
  final String userId;
  final String role;
}

class BookAppointmentRequested extends AppointmentEvent {
  const BookAppointmentRequested({
    required this.patientId,
    required this.doctorId,
    required this.appointmentDate,
    required this.timeSlot,
    required this.doctorType,
    required this.consultationFee,
    this.reason,
  });
  final String patientId;
  final String doctorId;
  final DateTime appointmentDate;
  final String timeSlot;
  final String doctorType;
  final double consultationFee;
  final String? reason;
}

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

class AppointmentBloc extends Bloc<AppointmentEvent, AppointmentState> {
  AppointmentBloc({required this.appointmentRepository})
      : super(const AppointmentInitial()) {
    on<LoadDoctorList>(_onLoadDoctors);
    on<LoadUserAppointments>(_onLoadAppointments);
    on<BookAppointmentRequested>(_onBookAppointment);
  }

  final AppointmentRepository appointmentRepository;

  Future<void> _onLoadDoctors(
    LoadDoctorList event,
    Emitter<AppointmentState> emit,
  ) async {
    emit(const AppointmentLoading());
    try {
      final list = event.doctorType != null && event.doctorType!.isNotEmpty
          ? await appointmentRepository.getDoctorsByType(event.doctorType!)
          : await appointmentRepository.getAllApprovedDoctors();
      emit(DoctorListLoaded(list));
    } on Exception catch (e) {
      emit(AppointmentFailure(e.toString()));
    }
  }

  Future<void> _onLoadAppointments(
    LoadUserAppointments event,
    Emitter<AppointmentState> emit,
  ) async {
    emit(const AppointmentLoading());
    try {
      final list = await appointmentRepository.getAppointmentsForUser(
        event.userId,
        event.role,
      );
      emit(AppointmentsLoaded(list));
    } on Exception catch (e) {
      emit(AppointmentFailure(e.toString()));
    }
  }

  Future<void> _onBookAppointment(
    BookAppointmentRequested event,
    Emitter<AppointmentState> emit,
  ) async {
    emit(const AppointmentLoading());
    try {
      final appt = await appointmentRepository.bookAppointment(
        patientId: event.patientId,
        doctorId: event.doctorId,
        appointmentDate: event.appointmentDate,
        timeSlot: event.timeSlot,
        doctorType: event.doctorType,
        consultationFee: event.consultationFee,
        reason: event.reason,
      );
      emit(AppointmentBookedState(appt));
    } on Exception catch (e) {
      emit(AppointmentFailure(e.toString()));
    }
  }
}
