import '../entities/disease.dart';

abstract class DiseaseRepository {
  Future<List<Disease>> getAllDiseases();
}
