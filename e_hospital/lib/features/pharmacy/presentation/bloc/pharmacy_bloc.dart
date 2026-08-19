import 'package:e_hospital/shared/domain/entities/entities.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class PharmacyEvent {
  const PharmacyEvent();
}

class LoadMedicines extends PharmacyEvent {
  const LoadMedicines();
}

class LoadPatientOrders extends PharmacyEvent {
  const LoadPatientOrders(this.patientId);
  final String patientId;
}

class PlaceOrderRequested extends PharmacyEvent {
  const PlaceOrderRequested({
    required this.patientId,
    required this.deliveryAddress,
    required this.items,
  });
  final String patientId;
  final String deliveryAddress;
  final List<({String medicineId, int quantity, double price})> items;
}

abstract class PharmacyState {
  const PharmacyState();
}

class PharmacyInitial extends PharmacyState {
  const PharmacyInitial();
}

class PharmacyLoading extends PharmacyState {
  const PharmacyLoading();
}

class MedicinesLoaded extends PharmacyState {
  const MedicinesLoaded(this.medicines);
  final List<MedicineEntity> medicines;
}

class OrdersLoaded extends PharmacyState {
  const OrdersLoaded(this.orders);
  final List<PharmacyOrderEntity> orders;
}

class OrderPlacedState extends PharmacyState {
  const OrderPlacedState(this.order);
  final PharmacyOrderEntity order;
}

class PharmacyFailure extends PharmacyState {
  const PharmacyFailure(this.message);
  final String message;
}

class PharmacyBloc extends Bloc<PharmacyEvent, PharmacyState> {
  PharmacyBloc({required this.pharmacyRepository})
      : super(const PharmacyInitial()) {
    on<LoadMedicines>(_onLoadMedicines);
    on<LoadPatientOrders>(_onLoadOrders);
    on<PlaceOrderRequested>(_onPlaceOrder);
  }

  final PharmacyRepository pharmacyRepository;

  Future<void> _onLoadMedicines(
    LoadMedicines event,
    Emitter<PharmacyState> emit,
  ) async {
    emit(const PharmacyLoading());
    try {
      final list = await pharmacyRepository.getAllMedicines();
      emit(MedicinesLoaded(list));
    } on Exception catch (e) {
      emit(PharmacyFailure(e.toString()));
    }
  }

  Future<void> _onLoadOrders(
    LoadPatientOrders event,
    Emitter<PharmacyState> emit,
  ) async {
    emit(const PharmacyLoading());
    try {
      final list =
          await pharmacyRepository.getOrdersForPatient(event.patientId);
      emit(OrdersLoaded(list));
    } on Exception catch (e) {
      emit(PharmacyFailure(e.toString()));
    }
  }

  Future<void> _onPlaceOrder(
    PlaceOrderRequested event,
    Emitter<PharmacyState> emit,
  ) async {
    emit(const PharmacyLoading());
    try {
      final order = await pharmacyRepository.placeOrder(
        patientId: event.patientId,
        deliveryAddress: event.deliveryAddress,
        items: event.items,
      );
      emit(OrderPlacedState(order));
    } on Exception catch (e) {
      emit(PharmacyFailure(e.toString()));
    }
  }
}
