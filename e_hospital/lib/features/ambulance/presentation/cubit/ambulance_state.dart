// ignore_for_file: prefer_const_constructors
import 'package:e_hospital/shared/domain/entities/entities.dart';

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
