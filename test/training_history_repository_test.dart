import 'package:flutter_test/flutter_test.dart';
import 'package:medi_assist/data/repositories/local_training_history_repository.dart';
import 'package:medi_assist/domain/entities/training_history_entry.dart';

void main() {
  String? stored;
  late LocalTrainingHistoryRepository repo;
  LocalTrainingHistoryRepository makeRepo() => LocalTrainingHistoryRepository(
    readString: (_) async => stored,
    writeString: (_, value) async {
      stored = value;
    },
  );
  TrainingHistoryEntry entry(String id) => TrainingHistoryEntry(
    id: id,
    createdAt: DateTime.utc(2026, 12, 7),
    title: 'Kurgusal vaka',
    status: 'matched',
    candidates: ['Migren'],
    questionCount: 10,
  );

  setUp(() {
    stored = null;
    repo = makeRepo();
  });

  test('Boş geçmiş okunur', () async {
    expect(await repo.getAll(), isEmpty);
  });
  test('Kayıt yeni repository örneğinden okunur', () async {
    await repo.save(entry('a'));
    final result = await makeRepo().getAll();
    expect(result.single.id, 'a');
    expect(result.single.candidates, ['Migren']);
    expect(result.single.questionCount, 10);
  });
  test('Aynı kayıt iki kez eklenmez', () async {
    await repo.save(entry('a'));
    await repo.save(entry('a'));
    expect(await repo.getAll(), hasLength(1));
  });
  test('Eşzamanlı kayıtlar kaybolmaz', () async {
    await Future.wait([repo.save(entry('a')), repo.save(entry('b'))]);
    expect((await repo.getAll()).map((e) => e.id), ['b', 'a']);
  });
  test('Tek kayıt silinir', () async {
    await repo.save(entry('a'));
    await repo.save(entry('b'));
    await repo.remove('a');
    expect((await repo.getAll()).single.id, 'b');
  });
  test('Tüm geçmiş temizlenir', () async {
    await repo.save(entry('a'));
    await repo.clear();
    expect(await makeRepo().getAll(), isEmpty);
  });
  test('En fazla 100 kayıt saklanır', () async {
    for (var i = 0; i < 101; i++) {
      await repo.save(entry('$i'));
    }
    final all = await repo.getAll();
    expect(all, hasLength(100));
    expect(all.first.id, '100');
    expect(all.last.id, '1');
  });
}
