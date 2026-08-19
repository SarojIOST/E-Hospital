import 'package:e_hospital/shared/domain/entities/entities.dart';
import 'package:e_hospital/shared/domain/repositories/repositories.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// ignore_for_file: prefer_const_constructors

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

class PharmacyCubit extends Cubit<PharmacyState> {
  PharmacyCubit({required this.pharmacyRepository})
      : super(const PharmacyInitial());

  final PharmacyRepository pharmacyRepository;

  Future<void> loadMedicines() async {
    emit(const PharmacyLoading());
    try {
      final list = await pharmacyRepository.getAllMedicines();
      emit(MedicinesLoaded(list));
    } on Exception catch (e) {
      emit(PharmacyFailure(e.toString()));
    }
  }

  Future<void> loadPatientOrders(String patientId) async {
    emit(const PharmacyLoading());
    try {
      final list = await pharmacyRepository.getOrdersForPatient(patientId);
      emit(OrdersLoaded(list));
    } on Exception catch (e) {
      emit(PharmacyFailure(e.toString()));
    }
  }

  Future<void> placeOrder({
    required String patientId,
    required String deliveryAddress,
    required List<({String medicineId, int quantity, double price})> items,
  }) async {
    emit(const PharmacyLoading());
    try {
      final order = await pharmacyRepository.placeOrder(
        patientId: patientId,
        deliveryAddress: deliveryAddress,
        items: items,
      );
      emit(OrderPlacedState(order));
    } on Exception catch (e) {
      emit(PharmacyFailure(e.toString()));
    }
  }
}
