import 'complaint_type.dart';

class Complaint {
  final ComplaintType type;
  final String name;
  final String description;

  const Complaint({
    required this.type,
    required this.name,
    required this.description,
  });
}
