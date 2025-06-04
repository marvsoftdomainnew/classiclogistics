// models/trip_model.dart

class TripModel {
  final String id;
  final String destination;
  final String date;
  final String status;

  TripModel({
    required this.id,
    required this.destination,
    required this.date,
    required this.status,
  });
}
