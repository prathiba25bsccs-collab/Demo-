import '../models/traffic_fine.dart';
import '../models/vehicle.dart';

/// Deterministic sample automobile fleet and challan records for the dashboard.
///
/// Dates are derived relative to [DateTime.now] (or an optional [referenceDate])
/// so overdue and upcoming statuses stay realistic across runs and tests.
abstract final class SampleChallans {
  static List<Vehicle> vehicles() {
    return const <Vehicle>[
      Vehicle(
        id: 'veh-1',
        plateNumber: 'TN 37 AB 4821',
        label: 'Honda City ZX',
        type: 'Car',
        notes: 'Daily commuter sedan',
      ),
      Vehicle(
        id: 'veh-2',
        plateNumber: 'KA 01 MJ 9034',
        label: 'Hyundai Creta SX',
        type: 'Car',
        notes: 'Weekend highway SUV',
      ),
      Vehicle(
        id: 'veh-3',
        plateNumber: 'TN 38 CK 1120',
        label: 'Royal Enfield Classic 350',
        type: 'Motorcycle',
        notes: 'City errands & short rides',
      ),
    ];
  }

  static List<TrafficFine> challans({DateTime? referenceDate}) {
    final now = referenceDate ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return <TrafficFine>[
      TrafficFine(
        id: 'ch-101',
        ticketNumber: 'CH-2026-8412',
        vehicleId: 'veh-1',
        plateNumber: 'TN 37 AB 4821',
        category: 'Speeding',
        amount: 1500,
        issuedDate: today.subtract(const Duration(days: 22)),
        dueDate: today.subtract(const Duration(days: 7)),
        location: 'Avinashi Road Flyover',
        status: FineStatus.unpaid,
        notes: 'Recorded 78 km/h in a 60 km/h zone.',
      ),
      TrafficFine(
        id: 'ch-102',
        ticketNumber: 'CH-2026-8504',
        vehicleId: 'veh-2',
        plateNumber: 'KA 01 MJ 9034',
        category: 'Red Light',
        amount: 1000,
        issuedDate: today.subtract(const Duration(days: 14)),
        dueDate: today.subtract(const Duration(days: 2)),
        location: 'MG Road Junction',
        status: FineStatus.unpaid,
        notes: 'Signal jump captured by ANPR camera.',
      ),
      TrafficFine(
        id: 'ch-103',
        ticketNumber: 'CH-2026-8599',
        vehicleId: 'veh-3',
        plateNumber: 'TN 38 CK 1120',
        category: 'No Helmet / Seatbelt',
        amount: 1000,
        issuedDate: today.subtract(const Duration(days: 4)),
        dueDate: today.add(const Duration(days: 11)),
        location: 'RS Puram Circle',
        status: FineStatus.unpaid,
        notes: 'Pillion rider helmet missing.',
      ),
      TrafficFine(
        id: 'ch-104',
        ticketNumber: 'CH-2026-8617',
        vehicleId: 'veh-2',
        plateNumber: 'KA 01 MJ 9034',
        category: 'Parking',
        amount: 500,
        issuedDate: today.subtract(const Duration(days: 10)),
        dueDate: today.add(const Duration(days: 5)),
        location: 'Indiranagar 100ft Rd',
        status: FineStatus.contested,
        notes: 'Submitted paid-parking receipt as proof.',
      ),
      TrafficFine(
        id: 'ch-105',
        ticketNumber: 'CH-2026-8103',
        vehicleId: 'veh-1',
        plateNumber: 'TN 37 AB 4821',
        category: 'Lane Violation',
        amount: 500,
        issuedDate: today.subtract(const Duration(days: 41)),
        dueDate: today.subtract(const Duration(days: 26)),
        location: 'Lakshmi Mills Signal',
        status: FineStatus.paid,
        paidDate: today.subtract(const Duration(days: 30)),
        notes: 'Paid online via UPI.',
      ),
      TrafficFine(
        id: 'ch-106',
        ticketNumber: 'CH-2026-8190',
        vehicleId: 'veh-3',
        plateNumber: 'TN 38 CK 1120',
        category: 'Parking',
        amount: 500,
        issuedDate: today.subtract(const Duration(days: 35)),
        dueDate: today.subtract(const Duration(days: 20)),
        location: 'Race Course Promenade',
        status: FineStatus.paid,
        paidDate: today.subtract(const Duration(days: 24)),
        notes: 'Cleared via e-challan portal.',
      ),
      TrafficFine(
        id: 'ch-107',
        ticketNumber: 'CH-2026-8245',
        vehicleId: 'veh-2',
        plateNumber: 'KA 01 MJ 9034',
        category: 'Speeding',
        amount: 2000,
        issuedDate: today.subtract(const Duration(days: 52)),
        dueDate: today.subtract(const Duration(days: 37)),
        location: 'NICE Expressway Toll 4',
        status: FineStatus.paid,
        paidDate: today.subtract(const Duration(days: 40)),
        notes: 'Receipt archived locally.',
      ),
      TrafficFine(
        id: 'ch-108',
        ticketNumber: 'CH-2026-8311',
        vehicleId: 'veh-1',
        plateNumber: 'TN 37 AB 4821',
        category: 'Expired Documents',
        amount: 1000,
        issuedDate: today.subtract(const Duration(days: 60)),
        dueDate: today.subtract(const Duration(days: 45)),
        location: 'Peelamedu Checkpost',
        status: FineStatus.paid,
        paidDate: today.subtract(const Duration(days: 48)),
        notes: 'PUC renewed and challan settled.',
      ),
    ];
  }
}
