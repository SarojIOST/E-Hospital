import 'package:e_hospital/shared/domain/entities/entities.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// ignore_for_file: prefer_const_constructors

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

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.authRepository}) : super(const AuthInitial());

  final AuthRepository authRepository;

  Future<void> checkAuth() async {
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

  Future<void> loginWithPhone(String phone, String otp) async {
    emit(const AuthLoading());
    try {
      final user = await authRepository.loginWithPhone(phone, otp);
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(const AuthFailure('Invalid credentials or user not found'));
      }
    } on Exception catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> registerPatient({
    required String fullName,
    required String email,
    required String phone,
  }) async {
    emit(const AuthLoading());
    try {
      final user = await authRepository.registerPatient(
        fullName: fullName,
        email: email,
        phone: phone,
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

  Future<void> registerDoctor({
    required String fullName,
    required String email,
    required String phone,
    required String doctorType,
    required String qualification,
    required int experienceYears,
    required String hospitalName,
    required double consultationFee,
  }) async {
    emit(const AuthLoading());
    try {
      final user = await authRepository.registerDoctor(
        fullName: fullName,
        email: email,
        phone: phone,
        doctorType: doctorType,
        qualification: qualification,
        experienceYears: experienceYears,
        hospitalName: hospitalName,
        consultationFee: consultationFee,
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

  Future<void> registerDeliveryPartner({
    required String fullName,
    required String email,
    required String phone,
    required String vehicleType,
    required String vehicleNumber,
    required String licenseNumber,
  }) async {
    emit(const AuthLoading());
    try {
      final user = await authRepository.registerDeliveryPartner(
        fullName: fullName,
        email: email,
        phone: phone,
        vehicleType: vehicleType,
        vehicleNumber: vehicleNumber,
        licenseNumber: licenseNumber,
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

  Future<void> logout() async {
    emit(const AuthLoading());
    await authRepository.logout();
    emit(const Unauthenticated());
  }
}
