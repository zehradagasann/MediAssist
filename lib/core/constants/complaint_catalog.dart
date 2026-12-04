import '../../domain/entities/complaint.dart';
import '../../domain/entities/complaint_type.dart';

class ComplaintCatalog {
  ComplaintCatalog._();

  static const List<Complaint> complaints = [
    Complaint(
      type: ComplaintType.headache,
      name: 'Baş ağrısı',
      description: 'Baş ağrısına ilişkin eğitim vakaları.',
    ),
    Complaint(
      type: ComplaintType.abdominalPain,
      name: 'Karın ağrısı',
      description: 'Karın ağrısına ilişkin eğitim vakaları.',
    ),
    Complaint(
      type: ComplaintType.cough,
      name: 'Öksürük',
      description: 'Öksürüğe ilişkin eğitim vakaları.',
    ),
    Complaint(
      type: ComplaintType.soreThroat,
      name: 'Boğaz ağrısı',
      description: 'Boğaz ağrısına ilişkin eğitim vakaları.',
    ),
    Complaint(
      type: ComplaintType.fever,
      name: 'Ateş',
      description: 'Ateşe ilişkin eğitim vakaları.',
    ),
  ];
}
