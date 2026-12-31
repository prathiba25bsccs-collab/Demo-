/// Immutable data model representing a tracked vehicle.
class Vehicle {
  const Vehicle({
    required this.id,
    required this.plateNumber,
    required this.label,
    this.type = 'Car',
    this.notes = '',
  });

  final String id;
  final String plateNumber;
  final String label;
  final String type;
  final String notes;

  Vehicle copyWith({
    String? id,
    String? plateNumber,
    String? label,
    String? type,
    String? notes,
  }) {
    return Vehicle(
      id: id ?? this.id,
      plateNumber: plateNumber ?? this.plateNumber,
      label: label ?? this.label,
      type: type ?? this.type,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'plateNumber': plateNumber,
      'label': label,
      'type': type,
      'notes': notes,
    };
  }

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: (json['id'] as String?) ?? '',
      plateNumber: (json['plateNumber'] as String?) ?? '',
      label: (json['label'] as String?) ?? '',
      type: (json['type'] as String?) ?? 'Car',
      notes: (json['notes'] as String?) ?? '',
    );
  }
}
