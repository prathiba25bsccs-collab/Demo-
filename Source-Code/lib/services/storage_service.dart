import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_constants.dart';
import '../models/traffic_fine.dart';
import '../models/vehicle.dart';

/// Offline-first persistence layer backed by [SharedPreferences].
class StorageService {
  StorageService({SharedPreferences? prefs}) : _prefs = prefs;

  SharedPreferences? _prefs;

  Future<SharedPreferences> _instance() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<List<TrafficFine>> loadFines() async {
    final prefs = await _instance();
    final raw = prefs.getString(AppConstants.finesStorageKey);
    if (raw == null || raw.isEmpty) return <TrafficFine>[];

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return <TrafficFine>[];
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(TrafficFine.fromJson)
          .toList();
    } catch (_) {
      return <TrafficFine>[];
    }
  }

  Future<void> saveFines(List<TrafficFine> fines) async {
    final prefs = await _instance();
    final encoded = jsonEncode(fines.map((fine) => fine.toJson()).toList());
    await prefs.setString(AppConstants.finesStorageKey, encoded);
  }

  Future<List<Vehicle>> loadVehicles() async {
    final prefs = await _instance();
    final raw = prefs.getString(AppConstants.vehiclesStorageKey);
    if (raw == null || raw.isEmpty) return <Vehicle>[];

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return <Vehicle>[];
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(Vehicle.fromJson)
          .toList();
    } catch (_) {
      return <Vehicle>[];
    }
  }

  Future<void> saveVehicles(List<Vehicle> vehicles) async {
    final prefs = await _instance();
    final encoded = jsonEncode(vehicles.map((vehicle) => vehicle.toJson()).toList());
    await prefs.setString(AppConstants.vehiclesStorageKey, encoded);
  }
}
