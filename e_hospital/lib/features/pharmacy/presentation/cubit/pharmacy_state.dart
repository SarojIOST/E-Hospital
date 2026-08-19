// ignore_for_file: prefer_const_constructors
import 'package:e_hospital/shared/domain/entities/entities.dart';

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
