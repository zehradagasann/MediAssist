import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/training_history_entry.dart';
import '../../domain/repositories/training_history_repository.dart';

class LocalTrainingHistoryRepository implements TrainingHistoryRepository {
  static const _key = 'mediassist_training_history_v1';
  static const maxEntries = 100;
  static final device = _createDeviceRepository();

  final Future<String?> Function(String) readString;
  final Future<void> Function(String, String) writeString;
  Future<void> _pending = Future<void>.value();

  LocalTrainingHistoryRepository({
    required this.readString,
    required this.writeString,
  });

  static LocalTrainingHistoryRepository _createDeviceRepository() {
    final preferences = SharedPreferencesAsync();
    return LocalTrainingHistoryRepository(
      readString: preferences.getString,
      writeString: preferences.setString,
    );
  }

  Future<List<TrainingHistoryEntry>> _read() async {
    final raw = await readString(_key);
    if (raw == null) return [];
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      throw const FormatException('Geçersiz geçmiş verisi.');
    }
    return decoded.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Geçersiz vaka kaydı.');
      }
      return TrainingHistoryEntry.fromJson(item);
    }).toList();
  }

  @override
  Future<List<TrainingHistoryEntry>> getAll() async {
    await _pending;
    return List.unmodifiable(await _read());
  }

  // Aynı repository içindeki yazma işlemlerini sıraya alır.
  Future<void> _enqueue(Future<void> Function() action) {
    final operation = _pending.then((_) => action());
    _pending = operation.then<void>(
      (_) {},
      onError: (Object _, StackTrace _) {},
    );
    return operation;
  }

  Future<void> _write(List<TrainingHistoryEntry> entries) => writeString(
    _key,
    jsonEncode(entries.map((entry) => entry.toJson()).toList()),
  );

  @override
  Future<void> save(TrainingHistoryEntry entry) => _enqueue(() async {
    final entries = await _read();
    entries.removeWhere((item) => item.id == entry.id);
    entries.insert(0, entry);
    await _write(entries.take(maxEntries).toList());
  });

  @override
  Future<void> remove(String id) => _enqueue(() async {
    final entries = await _read();
    entries.removeWhere((entry) => entry.id == id);
    await _write(entries);
  });

  @override
  Future<void> clear() => _enqueue(() => _write([]));
}
