import 'package:e_hospital/shared/domain/entities/entities.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class AmbulanceEvent {
  const AmbulanceEvent();
}

class RequestAmbulanceEvent extends AmbulanceEvent {
  const RequestAmbulanceEvent({
    required this.patientId,
    required this.pickupLat,
    required this.pickupLng,
    required this.pickupAddress,
    this.destinationAddress,
  });
  final String patientId;
  final double pickupLat;
  final double pickupLng;
  final String pickupAddress;
  final String? destinationAddress;
}

class LoadAmbulanceRequests extends AmbulanceEvent {
  const LoadAmbulanceRequests(this.patientId);
  final String patientId;
}

abstract class AmbulanceState {
  const AmbulanceState();
}

class AmbulanceInitial extends AmbulanceState {
  const AmbulanceInitial();
}

class AmbulanceLoading extends AmbulanceState {
  const AmbulanceLoading();
}

class AmbulanceRequestedState extends AmbulanceState {
  const AmbulanceRequestedState(this.request);
  final AmbulanceRequestEntity request;
}

class AmbulanceRequestsLoaded extends AmbulanceState {
  const AmbulanceRequestsLoaded(this.requests);
  final List<AmbulanceRequestEntity> requests;
}

class AmbulanceFailure extends AmbulanceState {
  const AmbulanceFailure(this.message);
  final String message;
}

class AmbulanceBloc extends Bloc<AmbulanceEvent, AmbulanceState> {
  AmbulanceBloc({required this.ambulanceRepository})
      : super(const AmbulanceInitial()) {
    on<RequestAmbulanceEvent>(_onRequestAmbulance);
    on<LoadAmbulanceRequests>(_onLoadRequests);
  }

  final AmbulanceRepository ambulanceRepository;

  Future<void> _onRequestAmbulance(
    RequestAmbulanceEvent event,
    Emitter<AmbulanceState> emit,
  ) async {
    emit(const AmbulanceLoading());
    try {
      final req = await ambulanceRepository.requestAmbulance(
        patientId: event.patientId,
        pickupLat: event.pickupLat,
        pickupLng: event.pickupLng,
        pickupAddress: event.pickupAddress,
        destinationAddress: event.destinationAddress,
      );
      emit(AmbulanceRequestedState(req));
    } on Exception catch (e) {
      emit(AmbulanceFailure(e.toString()));
    }
  }

  Future<void> _onLoadRequests(
    LoadAmbulanceRequests event,
    Emitter<AmbulanceState> emit,
  ) async {
    emit(const AmbulanceLoading());
    try {
      final list =
          await ambulanceRepository.getRequestsForPatient(event.patientId);
      emit(AmbulanceRequestsLoaded(list));
    } on Exception catch (e) {
      emit(AmbulanceFailure(e.toString()));
    }
  }
}
