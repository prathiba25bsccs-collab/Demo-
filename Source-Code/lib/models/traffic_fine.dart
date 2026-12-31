/// Status values for a recorded traffic fine.
enum FineStatus {
  unpaid,
  paid,
  contested;

  String get label => switch (this) {
        FineStatus.unpaid => 'Unpaid',
        FineStatus.paid => 'Paid',
        FineStatus.contested => 'Contested',
      };

  static FineStatus fromName(String? value) {
    return FineStatus.values.firstWhere(
      (status) => status.name == value,
      orElse: () => FineStatus.unpaid,
    );
  }
}

/// Immutable data model representing a single traffic fine.
class TrafficFine {
  const TrafficFine({
    required this.id,
    required this.ticketNumber,
    this.vehicleId,
    required this.plateNumber,
    required this.category,
    required this.amount,
    required this.issuedDate,
    required this.dueDate,
    this.location = '',
    this.status = FineStatus.unpaid,
    this.notes = '',
    this.paidDate,
  });

  final String id;
  final String ticketNumber;
  final String? vehicleId;
  final String plateNumber;
  final String category;
  final double amount;
  final DateTime issuedDate;
  final DateTime dueDate;
  final String location;
  final FineStatus status;
  final String notes;
  final DateTime? paidDate;

  bool get isOverdue {
    if (status == FineStatus.paid) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due = DateTime(dueDate.year, dueDate.month, dueDate.day);
    return due.isBefore(today);
  }

  String get effectiveStatusLabel => isOverdue && status == FineStatus.unpaid ? 'Overdue' : status.label;

  TrafficFine copyWith({
    String? id,
    String? ticketNumber,
    String? vehicleId,
    bool clearVehicleId = false,
    String? plateNumber,
    String? category,
    double? amount,
    DateTime? issuedDate,
    DateTime? dueDate,
    String? location,
    FineStatus? status,
    String? notes,
    DateTime? paidDate,
    bool clearPaidDate = false,
  }) {
    return TrafficFine(
      id: id ?? this.id,
      ticketNumber: ticketNumber ?? this.ticketNumber,
      vehicleId: clearVehicleId ? null : (vehicleId ?? this.vehicleId),
      plateNumber: plateNumber ?? this.plateNumber,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      issuedDate: issuedDate ?? this.issuedDate,
      dueDate: dueDate ?? this.dueDate,
      location: location ?? this.location,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      paidDate: clearPaidDate ? null : (paidDate ?? this.paidDate),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'ticketNumber': ticketNumber,
      'vehicleId': vehicleId,
      'plateNumber': plateNumber,
      'category': category,
      'amount': amount,
      'issuedDate': issuedDate.toIso8601String(),
      'dueDate': dueDate.toIso8601String(),
      'location': location,
      'status': status.name,
      'notes': notes,
      'paidDate': paidDate?.toIso8601String(),
    };
  }

  factory TrafficFine.fromJson(Map<String, dynamic> json) {
    return TrafficFine(
      id: (json['id'] as String?) ?? '',
      ticketNumber: (json['ticketNumber'] as String?) ?? '',
      vehicleId: json['vehicleId'] as String?,
      plateNumber: (json['plateNumber'] as String?) ?? '',
      category: (json['category'] as String?) ?? 'Other',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      issuedDate: DateTime.tryParse((json['issuedDate'] as String?) ?? '') ?? DateTime.now(),
      dueDate: DateTime.tryParse((json['dueDate'] as String?) ?? '') ?? DateTime.now(),
      location: (json['location'] as String?) ?? '',
      status: FineStatus.fromName(json['status'] as String?),
      notes: (json['notes'] as String?) ?? '',
      paidDate: json['paidDate'] is String ? DateTime.tryParse(json['paidDate'] as String) : null,
    );
  }
}
