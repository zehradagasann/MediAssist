import '../entities/training_history_entry.dart';

abstract class TrainingHistoryRepository {
  Future<List<TrainingHistoryEntry>> getAll();
  Future<void> save(TrainingHistoryEntry entry);
  Future<void> remove(String id);
  Future<void> clear();
}
