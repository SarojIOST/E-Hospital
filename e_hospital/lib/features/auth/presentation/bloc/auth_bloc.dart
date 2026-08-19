import 'package:e_hospital/shared/domain/entities/entities.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Events
abstract class AuthEvent {
  const AuthEvent();
}

class AuthCheckRequested extends AuthEvent {
  const AuthCheckRequested();
}

class AuthLoginRequested extends AuthEvent {
  const AuthLoginRequested({required this.phone, required this.otp});
  final String phone;
  final String otp;
}

class AuthPatientRegisterRequested extends AuthEvent {
  const AuthPatientRegisterRequested({
    required this.fullName,
    required this.email,
    required this.phone,
  });
  final String fullName;
  final String email;
  final String phone;
}

class AuthDoctorRegisterRequested extends AuthEvent {
  const AuthDoctorRegisterRequested({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.doctorType,
    required this.qualification,
    required this.experienceYears,
    required this.hospitalName,
    required this.consultationFee,
  });
  final String fullName;
  final String email;
  final String phone;
  final String doctorType;
  final String qualification;
  final int experienceYears;
  final String hospitalName;
  final double consultationFee;
}

class AuthDeliveryRegisterRequested extends AuthEvent {
  const AuthDeliveryRegisterRequested({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.vehicleType,
    required this.vehicleNumber,
    required this.licenseNumber,
  });
  final String fullName;
  final String email;
  final String phone;
  final String vehicleType;
  final String vehicleNumber;
  final String licenseNumber;
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

// States
abstract class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class Authenticated extends AuthState {
  const Authenticated(this.user);
  final UserEntity user;
}

class Unauthenticated extends AuthState {
  const Unauthenticated();
}

class AuthFailure extends AuthState {
  const AuthFailure(this.message);
  final String message;
}

// BLoC
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({required this.authRepository}) : super(const AuthInitial()) {
    on<AuthCheckRequested>(_onCheckRequested);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthPatientRegisterRequested>(_onPatientRegister);
    on<AuthDoctorRegisterRequested>(_onDoctorRegister);
    on<AuthDeliveryRegisterRequested>(_onDeliveryRegister);
    on<AuthLogoutRequested>(_onLogout);
  }

  final AuthRepository authRepository;

  Future<void> _onCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final user = await authRepository.getCurrentUser();
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(const Unauthenticated());
      }
    } on Exception catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final user = await authRepository.loginWithPhone(event.phone, event.otp);
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(const AuthFailure('Invalid credentials or user not found'));
      }
    } on Exception catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onPatientRegister(
    AuthPatientRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final user = await authRepository.registerPatient(
        fullName: event.fullName,
        email: event.email,
        phone: event.phone,
      );
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(const AuthFailure('Registration failed'));
      }
    } on Exception catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onDoctorRegister(
    AuthDoctorRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final user = await authRepository.registerDoctor(
        fullName: event.fullName,
        email: event.email,
        phone: event.phone,
        doctorType: event.doctorType,
        qualification: event.qualification,
        experienceYears: event.experienceYears,
        hospitalName: event.hospitalName,
        consultationFee: event.consultationFee,
      );
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(const AuthFailure('Registration failed'));
      }
    } on Exception catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onDeliveryRegister(
    AuthDeliveryRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final user = await authRepository.registerDeliveryPartner(
        fullName: event.fullName,
        email: event.email,
        phone: event.phone,
        vehicleType: event.vehicleType,
        vehicleNumber: event.vehicleNumber,
        licenseNumber: event.licenseNumber,
      );
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(const AuthFailure('Registration failed'));
      }
    } on Exception catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onLogout(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    await authRepository.logout();
    emit(const Unauthenticated());
  }
}
