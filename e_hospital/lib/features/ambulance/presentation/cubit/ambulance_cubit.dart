import 'package:e_hospital/features/ambulance/presentation/cubit/ambulance_state.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// ignore_for_file: prefer_const_constructors

class AmbulanceCubit extends Cubit<AmbulanceState> {
  AmbulanceCubit({required this.ambulanceRepository})
      : super(const AmbulanceInitial());

  final AmbulanceRepository ambulanceRepository;

  Future<void> requestAmbulance({
    required String patientId,
    required double pickupLat,
    required double pickupLng,
    required String pickupAddress,
    String? destinationAddress,
  }) async {
    emit(const AmbulanceLoading());
    try {
      final req = await ambulanceRepository.requestAmbulance(
        patientId: patientId,
        pickupLat: pickupLat,
        pickupLng: pickupLng,
        pickupAddress: pickupAddress,
        destinationAddress: destinationAddress,
      );
      emit(AmbulanceRequestedState(req));
    } on Exception catch (e) {
      emit(AmbulanceFailure(e.toString()));
    }
  }

  Future<void> loadAmbulanceRequests(String patientId) async {
    emit(const AmbulanceLoading());
    try {
      final list = await ambulanceRepository.getRequestsForPatient(patientId);
      emit(AmbulanceRequestsLoaded(list));
    } on Exception catch (e) {
      emit(AmbulanceFailure(e.toString()));
    }
  }
}
