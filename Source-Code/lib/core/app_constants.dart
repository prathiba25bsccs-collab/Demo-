/// Core constants for the TrafficFine Tracker application.
///
/// Additive scaffold file; existing template core files remain unchanged.
abstract final class AppConstants {
  static const String appName = 'TrafficFine Tracker';
  static const String appSubtitle = 'Offline fine & vehicle manager';
  static const String defaultCurrencySymbol = '₹';

  static const String finesStorageKey = 'traffic_fine_tracker.fines.v1';
  static const String vehiclesStorageKey = 'traffic_fine_tracker.vehicles.v1';

  static const List<String> violationCategories = <String>[
    'Speeding',
    'Red Light',
    'Parking',
    'No Helmet / Seatbelt',
    'Lane Violation',
    'Expired Documents',
    'Mobile Phone Use',
    'Other',
  ];

  static const List<String> vehicleTypes = <String>[
    'Car',
    'Motorcycle',
    'Scooter',
    'Truck / Van',
    'Other',
  ];
}
