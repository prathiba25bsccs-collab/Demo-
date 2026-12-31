import 'package:flutter/foundation.dart';

import '../models/traffic_fine.dart';
import '../models/vehicle.dart';
import '../services/storage_service.dart';

/// Lightweight [ChangeNotifier] controller for TrafficFine Tracker state.
///
/// Prepared as part of the non-destructive scaffold and ready to wire into
/// `TrafficFineTrackerApp` during Milestone M1.
class FineTrackerController extends ChangeNotifier {
  FineTrackerController({StorageService? storageService})
      : _storage = storageService ?? StorageService();

  final StorageService _storage;

  final List<TrafficFine> _fines = <TrafficFine>[];
  final List<Vehicle> _vehicles = <Vehicle>[];
  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;
  List<TrafficFine> get fines => List<TrafficFine>.unmodifiable(_fines);
  List<Vehicle> get vehicles => List<Vehicle>.unmodifiable(_vehicles);

  double get totalUnpaidAmount => _fines
      .where((fine) => fine.status != FineStatus.paid)
      .fold(0.0, (sum, fine) => sum + fine.amount);

  double get totalPaidAmount => _fines
      .where((fine) => fine.status == FineStatus.paid)
      .fold(0.0, (sum, fine) => sum + fine.amount);

  int get overdueCount => _fines.where((fine) => fine.isOverdue).length;

  Future<void> load() async {
    final loadedFines = await _storage.loadFines();
    final loadedVehicles = await _storage.loadVehicles();
    _fines
      ..clear()
      ..addAll(loadedFines);
    _vehicles
      ..clear()
      ..addAll(loadedVehicles);
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> addFine(TrafficFine fine) async {
    _fines.add(fine);
    notifyListeners();
    await _storage.saveFines(_fines);
  }

  Future<void> updateFine(TrafficFine updated) async {
    final index = _fines.indexWhere((fine) => fine.id == updated.id);
    if (index == -1) return;
    _fines[index] = updated;
    notifyListeners();
    await _storage.saveFines(_fines);
  }

  Future<void> markFinePaid(String id, {DateTime? paidDate}) async {
    final index = _fines.indexWhere((fine) => fine.id == id);
    if (index == -1) return;
    _fines[index] = _fines[index].copyWith(
      status: FineStatus.paid,
      paidDate: paidDate ?? DateTime.now(),
    );
    notifyListeners();
    await _storage.saveFines(_fines);
  }

  Future<void> deleteFine(String id) async {
    _fines.removeWhere((fine) => fine.id == id);
    notifyListeners();
    await _storage.saveFines(_fines);
  }

  Future<void> addVehicle(Vehicle vehicle) async {
    _vehicles.add(vehicle);
    notifyListeners();
    await _storage.saveVehicles(_vehicles);
  }

  Future<void> deleteVehicle(String id) async {
    _vehicles.removeWhere((vehicle) => vehicle.id == id);
    notifyListeners();
    await _storage.saveVehicles(_vehicles);
  }
}
